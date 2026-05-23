## 2026-05-13 - [Fix JSON Injection in Shell Script]
**Vulnerability:** The `.gemini/hooks/check_git.sh` script used unescaped string interpolation to generate JSON output (`echo "{ \"message\": \"$MESSAGE\" }"`). If `$MESSAGE` contained quotes or backslashes, it would invalidate the JSON format or allow a user to inject arbitrary fields.
**Learning:** Shell string interpolation is an insecure method for constructing structured formats like JSON, as it's trivial to accidentally break syntax or introduce injection flaws.
**Prevention:** Always use tools like `jq` with argument binding (`jq -n --arg var "val"`) to safely construct JSON payloads in bash, ensuring proper escaping and valid output.
