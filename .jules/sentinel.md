## 2024-05-13 - JSON Injection in Bash Scripts
**Vulnerability:** String interpolation used to construct JSON payload in bash script `.gemini/hooks/check_git.sh`, leading to potential JSON injection if variable contains unescaped quotes.
**Learning:** Bash lacks native JSON parsing and serialization; raw string concatenation is inherently unsafe for JSON objects when including variables.
**Prevention:** Always use a dedicated tool like `jq` with the `--arg` flag instead of string interpolation for safely constructing JSON in bash scripts.
