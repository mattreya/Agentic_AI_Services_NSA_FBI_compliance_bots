## 2024-06-30 - Prevent JSON Injection in Bash Hook Scripts
**Vulnerability:** String interpolation (`echo -e "{\"key\": \"$VALUE\"}"`) was used to construct JSON output in the `.gemini/hooks/check_git.sh` script, making it vulnerable to JSON injection if `$MESSAGE` contained unescaped quotes or JSON control characters.
**Learning:** Even internal tool scripts that pass messages to other components (like Gemini CLI hooks) need robust JSON encoding. Relying on simple string interpolation for JSON in Bash is inherently unsafe.
**Prevention:** Always use tools like `jq --arg` to safely construct JSON payloads in shell scripts instead of raw string interpolation.
