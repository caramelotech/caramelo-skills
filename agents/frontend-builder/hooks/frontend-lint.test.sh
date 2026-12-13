#!/bin/bash
# Self-check for frontend-lint.sh with fake linters. Run: bash frontend-lint.test.sh (needs node and npm).
hook="$(cd "$(dirname "$0")" && pwd)/frontend-lint.sh"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT; cd "$tmp" || exit 1
fails=0
# timeout catches endless loops; macOS has it only as gtimeout (coreutils), so run without it there.
t=$(command -v timeout || command -v gtimeout)

# run <name> <expected exit> <stdin>: feeds the hook like Claude Code does.
run() {
  echo "$3" | ${t:+$t 20} bash "$hook" 2>/dev/null; got=$?
  if [ "$got" -eq "$2" ]; then echo "ok   $1"; else echo "FAIL $1 (exit $got, want $2)"; fails=$((fails + 1)); fi
}
json() { node -e 'console.log(JSON.stringify({tool_input:{file_path:process.argv[1]}}))' "$1"; }
fake_bin() { mkdir -p "$(dirname "$1")"; printf '#!/bin/bash\n%s\n' "$2" > "$1"; chmod +x "$1"; }

# Relative path with no package.json above it must end, not loop.
mkdir loose && echo x > loose/a.ts
run "no package.json, relative path" 0 "$(json loose/a.ts)"

run "invalid JSON" 0 "garbage"

# Monorepo: ESLint and its config are hoisted to the root; the path comes with backslashes.
mkdir -p mono/apps/web/app && echo '{}' > mono/package.json && echo '{}' > mono/apps/web/package.json
echo 'export default []' > mono/eslint.config.mjs && echo x > mono/apps/web/app/page.tsx
fake_bin mono/node_modules/.bin/eslint 'echo "problem"; exit 1'
run "monorepo, hoisted eslint, backslash path" 2 "$(json "$(echo "$tmp/mono/apps/web/app/page.tsx" | tr / '\\')")"

# ESLint 8: no --no-warn-ignored, and an ignored file is only a warning.
mkdir -p old && echo '{}' > old/package.json && echo '{}' > old/.eslintrc.json && echo x > old/next.config.js
fake_bin old/node_modules/.bin/eslint 'case "$*" in *--no-warn-ignored*) echo "Invalid option --no-warn-ignored"; exit 2;; esac; echo "File ignored because of a matching ignore pattern"; exit 1'
run "eslint 8, ignored file" 0 "$(json "$tmp/old/next.config.js")"

# ESLint that cannot run (exit 2, e.g. missing config) warns the user instead of blocking the agent.
mkdir -p broken && echo '{}' > broken/package.json && echo '{}' > broken/.eslintrc.json && echo x > broken/a.ts
fake_bin broken/node_modules/.bin/eslint 'echo "ESLint could not find a config file"; exit 2'
run "eslint cannot run" 1 "$(json "$tmp/broken/a.ts")"

# No ESLint: npm run lint blocks only when its output names the edited file.
mkdir -p npm/app && echo x > npm/app/page.tsx && echo x > npm/app/other.tsx
echo '{"scripts":{"lint":"node lint.js"}}' > npm/package.json
echo 'console.log("./app/other.tsx: error"); process.exit(1)' > npm/lint.js
run "npm run lint, error in another file" 0 "$(json "$tmp/npm/app/page.tsx")"
echo 'console.log("./app/page.tsx: error"); process.exit(1)' > npm/lint.js
run "npm run lint, error in the edited file" 2 "$(json "$tmp/npm/app/page.tsx")"
echo 'console.log("app\\page.tsx: error"); process.exit(1)' > npm/lint.js
run "npm run lint, Windows-style path" 2 "$(json "$tmp/npm/app/page.tsx")"

[ "$fails" -eq 0 ] && echo "all passed" || { echo "$fails failed"; exit 1; }
