## 2025-02-14 - Bash JSON Injection
**Vulnerability:** Constructing JSON in bash scripts using string interpolation with variables (e.g., `echo -e "{\"message\": \"$VAR\"}"`) is vulnerable to JSON injection if the variables contain unescaped quotes or other JSON control characters.
**Learning:** This repo builds JSON strings manually in hook scripts, which might result in malformed JSON outputs or injection vulnerabilities if the input contains unexpected characters.
**Prevention:** Use `jq` with the `--arg` flag instead of string interpolation to safely construct JSON in bash scripts.
