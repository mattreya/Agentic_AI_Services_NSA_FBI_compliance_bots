## 2024-07-03 - Prevent JSON Injection in Bash scripts
**Vulnerability:** Constructing JSON in bash scripts using string interpolation (e.g. `echo -e "{ \"message\": \"$VAR\" }"`) creates a JSON injection vulnerability if `$VAR` contains unescaped quotes or newlines.
**Learning:** Found an instance in `.gemini/hooks/check_git.sh` where `MESSAGE` was being concatenated directly into a JSON string via `echo -e`. If `MESSAGE` ever contained `"` or `\n`, it would break the JSON output or allow injecting arbitrary JSON fields.
**Prevention:** Always use `jq` to construct JSON safely in shell scripts. E.g., `jq -n --arg var "$VAR" '{ "message": $var }'`. This ensures `jq` safely encodes any strings before putting them in the JSON payload.
