## 2024-06-07 - Prevent JSON Injection in Bash Hooks
**Vulnerability:** Bash script (`.gemini/hooks/check_git.sh`) was using string interpolation to construct JSON, which is vulnerable to JSON injection if variables contain quotes or other special characters.
**Learning:** String interpolation in JSON construction is prone to bugs and injection.
**Prevention:** Use `jq` with the `--arg` flag to safely construct JSON objects by letting `jq` handle escaping automatically.
