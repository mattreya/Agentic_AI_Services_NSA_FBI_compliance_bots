## 2026-06-20 - [Fix JSON injection risk in hook script]
**Vulnerability:** Found string-interpolated JSON (`echo -e "{\\"message\\": \\"$MESSAGE\\"}"`) in a bash hook script (`.gemini/hooks/check_git.sh`). This allowed potential command or JSON injection if the `$MESSAGE` variable contained unescaped double quotes or backslashes.
**Learning:** Bash lacks built-in JSON serialization. Relying on `echo` and string manipulation for constructing JSON objects makes the script highly vulnerable to malformed outputs and injection attacks, especially when user or environment-controlled variables are included.
**Prevention:** Always use tools like `jq` with the `--arg` flag (e.g., `jq -n --arg msg "$MESSAGE" '{message: $msg}'`) to securely serialize strings into JSON within bash scripts.
