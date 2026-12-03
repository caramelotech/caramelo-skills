#!/bin/bash
# PostToolUse hook for the frontend-builder agent (caramelo-skills): lint the file that was just edited.
# Uses the project's own ESLint (zero warnings) or Stylelint; needs node and python3 on PATH.
# Exit 2 + stderr sends the lint errors back to the agent so it fixes them.
# Files with no linter around them (standalone HTML, no package.json) pass silently.

file=$(python3 -c 'import json,sys; d=json.load(sys.stdin); print((d.get("tool_input") or {}).get("file_path",""))' 2>/dev/null)
[ -n "$file" ] && [ -f "$file" ] || exit 0

case "$file" in
  *.js|*.jsx|*.ts|*.tsx|*.mjs|*.cjs|*.vue|*.svelte|*.astro|*.css|*.scss) ;;
  *) exit 0 ;;
esac

# Nearest folder with a package.json is the project root.
dir=$(dirname "$file")
while [ "$dir" != "/" ] && [ ! -f "$dir/package.json" ]; do dir=$(dirname "$dir"); done
[ -f "$dir/package.json" ] || exit 0
cd "$dir" || exit 0

has_eslint_config() { ls eslint.config.* .eslintrc* 2>/dev/null | grep -q . || grep -q '"eslintConfig"' package.json; }

case "$file" in
  *.css|*.scss)
    if ls .stylelintrc* stylelint.config.* 2>/dev/null | grep -q . && [ -x node_modules/.bin/stylelint ]; then
      out=$(node_modules/.bin/stylelint "$file" 2>&1) || { echo "stylelint failed for $file:" >&2; echo "$out" | tail -40 >&2; exit 2; }
    fi
    exit 0 ;;
esac

if has_eslint_config && [ -x node_modules/.bin/eslint ]; then
  out=$(node_modules/.bin/eslint --max-warnings 0 --no-warn-ignored "$file" 2>&1); code=$?
  # Older ESLint (8.x) does not know --no-warn-ignored.
  if [ $code -ne 0 ] && echo "$out" | grep -q "warn-ignored"; then
    out=$(node_modules/.bin/eslint --max-warnings 0 "$file" 2>&1); code=$?
  fi
  [ $code -eq 0 ] || { echo "ESLint failed for $file (fix these before continuing):" >&2; echo "$out" | tail -40 >&2; exit 2; }
elif grep -q '"lint"' package.json; then
  out=$(npm run lint --silent 2>&1) || { echo "npm run lint failed after editing $file:" >&2; echo "$out" | tail -40 >&2; exit 2; }
fi
exit 0
