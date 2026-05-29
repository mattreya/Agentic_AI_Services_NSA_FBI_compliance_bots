## 2026-05-29 - Prevent JSON Injection in Bash Scripts
**Vulnerability:** Constructing JSON in bash scripts using string interpolation (e.g. `echo -e "{ \"message\": \"$MESSAGE\" }"`) is vulnerable to JSON injection if `$MESSAGE` contains characters like quotes or newlines.
**Learning:** Bash string interpolation doesn't automatically escape JSON special characters, leading to potentially malformed or hijacked JSON output.
**Prevention:** Always use `jq` with the `--arg` flag to safely construct JSON objects in bash scripts, as `jq` automatically escapes special characters.