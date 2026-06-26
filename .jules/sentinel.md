## 2024-06-26 - Prevent JSON Injection in Bash Scripts
**Vulnerability:** Constructing JSON strings using `echo` and string interpolation (e.g., `echo "{\"key\": \"$VALUE\"}"`) in shell scripts allows for JSON injection if the user controls `$VALUE`. A malicious string with quotes and newlines can break the JSON format or inject new fields.
**Learning:** Found in `.gemini/hooks/check_git.sh`, where a user-controlled message could potentially disrupt JSON structures. Always avoid manual JSON formatting via string concatenation in shell scripts.
**Prevention:** Use `jq` with the `--arg` flag (e.g., `jq -n --arg val "$VALUE" '{"key": $val}'`) to safely serialize bash variables into JSON format without injection risks.
