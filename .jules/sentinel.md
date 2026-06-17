## 2026-06-17 - JSON Injection in Bash Scripts
**Vulnerability:** Command injection risk via string interpolation in bash scripts building JSON. Specifically, `.gemini/hooks/check_git.sh` used string interpolation via `echo -e` to construct JSON strings with variables (`$MESSAGE`) that could potentially break the JSON structure or allow injection if the message included quotes or newlines.
**Learning:** Bash string interpolation is unsafe for generating JSON as it does not automatically escape JSON special characters (like quotes, backslashes, or control characters).
**Prevention:** Always use `jq -n --arg` to pass variables securely to `jq` for constructing JSON objects instead of manual string interpolation.
