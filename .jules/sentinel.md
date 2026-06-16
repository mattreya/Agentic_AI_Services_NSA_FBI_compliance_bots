## 2024-06-16 - [Prevent JSON Injection in Bash Scripts]
**Vulnerability:** Bash scripts creating JSON using `echo -e` string interpolation (e.g. `echo "{\"message\": \"$MESSAGE\"}"`) are vulnerable to JSON injection if `$MESSAGE` contains quotes or backslashes.
**Learning:** This vulnerability existed in `.gemini/hooks/check_git.sh` where git status messages were directly interpolated into a JSON string sent to the Gemini CLI.
**Prevention:** Always use `jq` with the `--arg` flag to construct JSON objects safely in bash scripts, which automatically handles quoting and escaping of variable values.
