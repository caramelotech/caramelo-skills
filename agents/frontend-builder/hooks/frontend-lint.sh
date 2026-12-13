#!/bin/bash
# PostToolUse hook for the frontend-builder agent (caramelo-skills): lint the file that was just edited.
# Uses the project's own ESLint (zero warnings) or Stylelint; needs node on PATH.
# Exit 2 + stderr sends the lint errors back to the agent so it fixes them.
# Files with no linter around them (standalone HTML, no package.json) pass silently.

file=$(node -e 'let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{try{console.log((JSON.parse(s).tool_input||{}).file_path||"")}catch{}})')
file=${file//\\//}
[ -n "$file" ] && [ -f "$file" ] || exit 0
# Make the path absolute so it still resolves after the cd calls below.
case "$file" in /*|?:/*) ;; *) file=$PWD/$file ;; esac

case "$file" in
  *.js|*.jsx|*.ts|*.tsx|*.mjs|*.cjs|*.vue|*.svelte|*.astro|*.css|*.scss) ;;
  *) exit 0 ;;
esac

# Nearest folder with a package.json is the project root.
dir=$(dirname "$file")
while [ ! -f "$dir/package.json" ]; do parent=$(dirname "$dir"); [ "$parent" = "$dir" ] && break; dir=$parent; done
[ -f "$dir/package.json" ] || exit 0
cd "$dir" || exit 0

# Walk up the folders until one of the paths exists (linters are hoisted in monorepos).
find_up() {
  d=$PWD
  while :; do
    for f in "$@"; do [ -e "$d/$f" ] && { echo "$d/$f"; return 0; }; done
    p=$(dirname "$d"); [ "$p" = "$d" ] && return 1; d=$p
  done
}

case "$file" in
  *.css|*.scss)
    stylelint_bin=$(find_up node_modules/.bin/stylelint)
    stylelint_cfg=$(find_up .stylelintrc .stylelintrc.json .stylelintrc.js .stylelintrc.cjs .stylelintrc.mjs .stylelintrc.yml .stylelintrc.yaml stylelint.config.js stylelint.config.cjs stylelint.config.mjs stylelint.config.ts)
    if [ -n "$stylelint_bin" ] && [ -n "$stylelint_cfg" ]; then
      out=$("$stylelint_bin" "$file" 2>&1) || { echo "stylelint failed for $file:" >&2; echo "$out" | tail -40 >&2; exit 2; }
    fi
    exit 0 ;;
esac

eslint_bin=$(find_up node_modules/.bin/eslint)
eslint_cfg=$(find_up eslint.config.js eslint.config.mjs eslint.config.cjs eslint.config.ts eslint.config.mts eslint.config.cts .eslintrc.js .eslintrc.cjs .eslintrc.json .eslintrc.yml .eslintrc.yaml .eslintrc)

if [ -n "$eslint_bin" ] && { [ -n "$eslint_cfg" ] || grep -q '"eslintConfig"' package.json; }; then
  # ESLint 9 looks for the flat config from the current folder.
  [ -n "$eslint_cfg" ] && cd "$(dirname "$eslint_cfg")"
  out=$("$eslint_bin" --max-warnings 0 --no-warn-ignored "$file" 2>&1); code=$?
  # Older ESLint (8.x) does not know --no-warn-ignored.
  if [ $code -ne 0 ] && echo "$out" | grep -q "warn-ignored"; then
    out=$("$eslint_bin" --max-warnings 0 "$file" 2>&1); code=$?
    # ESLint 8 reports ignored files as a warning, which is not a real problem.
    echo "$out" | grep -q "File ignored because" && code=0
  fi
  # Exit 2 means ESLint could not run (bad or missing config): warn the user, but do not send the agent to fix the config.
  [ $code -eq 2 ] && { echo "ESLint could not run for $file:" >&2; echo "$out" | tail -20 >&2; exit 1; }
  [ $code -eq 0 ] || { echo "ESLint failed for $file (fix these before continuing):" >&2; echo "$out" | tail -40 >&2; exit 2; }
elif grep -q '"lint"' package.json; then
  # Block only when the errors mention the edited file, so old errors elsewhere do not stall the agent.
  # Match the path relative to the project root, with either slash: tools print it as ./app/x.tsx or C:\...\app\x.tsx.
  rel=${file#"$dir"/}
  if ! out=$(npm run lint --silent 2>&1) && echo "$out" | grep -qF -e "$rel" -e "${rel//\//\\}"; then
    echo "npm run lint failed for $file:" >&2; echo "$out" | grep -F -A20 -e "$rel" -e "${rel//\//\\}" | tail -40 >&2; exit 2
  fi
fi
exit 0
