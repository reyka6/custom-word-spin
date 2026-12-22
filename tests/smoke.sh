#!/usr/bin/env bash
# 임시 HOME에서만 돈다. 실제 ~/.claude/settings.json은 건드리지 않는다.
set -uo pipefail
cd "$(dirname "$0")/.."
CLI="$PWD/bin/custom-word-spin"
HOME="$(mktemp -d)"; export HOME
trap 'rm -rf "$HOME"' EXIT
SETTINGS="$HOME/.claude/settings.json"
mkdir -p "$HOME/.claude"
fail=0
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: expected [$3], got [$2]"; fail=1; fi; }
get() { jq -r "$1" "$SETTINGS" | tr -d '\r'; }
theme() { jq -r '.verbs[0]' "themes/$1.json" | tr -d '\r'; }

echo '{"model":"keep-me"}' > "$SETTINGS"
bash "$CLI" install zen >/dev/null;                      check "install zen" "$(get '.spinnerVerbs.verbs[0]')" "$(theme zen)"
bash "$CLI" install korean --mode append >/dev/null;     check "append mode" "$(get '.spinnerVerbs.mode')" append
bash "$CLI" install zen --mode bogus >/dev/null;         check "bad mode rejected" "$?" 1
bash "$CLI" mix coffee zen >/dev/null;                   check "mix" "$(get '.spinnerVerbs.verbs | length > 20')" true
check "current has no CR" "$(bash "$CLI" current | tr -cd '\r' | wc -c | tr -d ' ')" 0
bash "$CLI" reset >/dev/null;                            check "reset keeps other settings" "$(get 'tojson')" '{"model":"keep-me"}'

# 화살표: 언어 2번째(한국어) → 첫 테마 → y
printf '\x1b[B\n\ny' | bash "$CLI" install >/dev/null;   check "pick 2nd language" "$(get '.spinnerVerbs.verbs[0]')" "$(theme korean)"
# 영어 → 아래 2, 위 1 → 두 번째 테마
printf '\n\x1b[B\x1b[B\x1b[A\ny' | bash "$CLI" install >/dev/null; check "pick 2nd theme" "$(get '.spinnerVerbs.verbs[0]')" "$(theme dev-humor)"

CWS_THEMES_DIR="$HOME/none" bash "$CLI" list >/dev/null; check "missing themes dir fails" "$?" 1
exit $fail
