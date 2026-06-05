## 2024-05-18 - Prevent JSON Injection in Shell Scripts
**Vulnerability:** Shell scripts generating JSON output used string interpolation (`echo -e "{\"message\": \"$MESSAGE\"}"`), which is vulnerable to JSON injection if `$MESSAGE` contains unescaped characters like quotes or newlines.
**Learning:** Constructing JSON strings manually in bash is error-prone and insecure when dealing with dynamic or user-controlled input, as it can break the JSON structure or allow injection attacks.
**Prevention:** Always use `jq` with the `--arg` flag (e.g., `jq -n --arg msg "$MESSAGE" '{"message": $msg}'`) to safely construct JSON objects in bash scripts, as `jq` handles necessary escaping automatically.
