## 2026-05-21 - JSON Injection in Bash Scripts
**Vulnerability:** Bash scripts constructing JSON strings via `echo` or `echo -e` string interpolation (e.g., in `.gemini/hooks/check_git.sh`) are vulnerable to JSON injection if variables contain unescaped quotes or JSON syntax characters.
**Learning:** Shell scripts generating JSON for inter-process communication (like the Gemini CLI hooks) must safely encode data to prevent breaking the JSON format and injecting arbitrary fields.
**Prevention:** Always use `jq` with the `--arg` flag to construct JSON in shell scripts. This safely handles encoding of all variables.
