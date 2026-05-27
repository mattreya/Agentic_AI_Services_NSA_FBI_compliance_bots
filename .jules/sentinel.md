## 2026-05-27 - [CRITICAL] Prevent JSON Injection in bash hooks
**Vulnerability:** Bash scripts generating JSON via `echo -e` string interpolation are vulnerable to JSON injection. If variables like `$MESSAGE` contain unescaped quotes or backslashes, they will result in malformed JSON or inject malicious properties.
**Learning:** Hardcoding JSON strings with string interpolation from variables is unsafe for dynamically generated content.
**Prevention:** Always use `jq -n --arg name "value" '{key: $name}'` to safely construct JSON payloads within bash scripts.
