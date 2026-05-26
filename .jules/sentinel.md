## 2024-05-26 - JSON Injection in Bash Scripts
**Vulnerability:** Found manual string interpolation (`echo -e "{\n \"key\": \"$VALUE\"}"`) to generate JSON in bash scripts, leading to JSON injection if `$VALUE` contains unescaped quotes or control characters.
**Learning:** Bash string interpolation is unsafe for generating JSON as it doesn't escape characters properly. This is a common pattern that can lead to broken JSON or malicious payload execution depending on where the JSON is processed.
**Prevention:** Always use `jq --arg` or similar proper JSON encoding tools to safely construct JSON in shell scripts.
