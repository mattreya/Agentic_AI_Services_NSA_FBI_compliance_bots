## 2026-06-11 - JSON Injection in Bash Scripts

**Vulnerability:** The script `.gemini/hooks/check_git.sh` used `echo -e` and string interpolation to construct JSON objects using unescaped string variables (`$MESSAGE`). This allows for JSON injection if the message string contains unescaped double quotes, newlines, or other special JSON characters.

**Learning:** When generating structured formats like JSON from bash scripts, direct string interpolation is highly error-prone and insecure. Any user-controlled or dynamically generated string containing characters like `"` or `\` can break the JSON syntax or inject arbitrary key-value pairs.

**Prevention:** Always use dedicated tools like `jq` with the `--arg` or `--argjson` flags to safely construct JSON in bash scripts. This ensures all values are properly escaped and encoded for JSON according to standard conventions.
