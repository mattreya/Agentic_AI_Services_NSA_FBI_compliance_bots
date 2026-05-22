## 2024-05-22 - Prevent JSON Injection in Shell Scripts
**Vulnerability:** Constructing JSON in bash scripts using string interpolation (e.g. `echo -e "{\"message\": \"$VAR\"}"`) is prone to JSON injection. An attacker could inject unescaped quotes or newlines in `$VAR` to malform the JSON or execute unintended logic.
**Learning:** Shell scripts generating JSON payloads to interact with AI agents or other systems must safely serialize inputs. String concatenation in bash doesn't properly escape JSON characters.
**Prevention:** Use `jq` with the `--arg` flag to pass shell variables. `jq` securely handles character escaping and constructs safe JSON structures, e.g., `jq -n --arg msg "$VAR" '{ message: $msg }'`.
