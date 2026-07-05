## 2024-07-05 - Fix JSON Injection in Bash Script
**Vulnerability:** Found a JSON injection vulnerability in `.gemini/hooks/check_git.sh` where a string variable (`$MESSAGE`) was directly interpolated into a JSON string using `echo -e`. If `$MESSAGE` contained quotes or backslashes, it would break the JSON structure and potentially allow arbitrary JSON injection.
**Learning:** Directly interpolating bash variables into JSON strings using `echo` is dangerous and error-prone, especially when the variables might contain special characters.
**Prevention:** Always use `jq` with the `--arg` flag (e.g., `jq -n --arg var "$VAL" '{"key": $var}'`) to safely construct JSON in bash scripts. This ensures proper escaping of all special characters.
