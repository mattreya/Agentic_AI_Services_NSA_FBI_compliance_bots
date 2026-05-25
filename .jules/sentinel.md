## 2026-05-13 - JSON Injection in Bash Script
**Vulnerability:** Found `echo -e` constructing JSON with string interpolation in `.gemini/hooks/check_git.sh`, which is vulnerable to JSON injection if `$MESSAGE` contained quotes or backslashes.
**Learning:** String interpolation in shell scripts building JSON is unsafe and can lead to malformed output or code execution depending on where the JSON is parsed.
**Prevention:** Always use `jq -n --arg` to safely inject shell variables into JSON output.
