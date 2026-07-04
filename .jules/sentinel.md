## 2024-07-04 - Prevent JSON Injection in Bash Scripts
**Vulnerability:** Constructing JSON strings in bash scripts using string interpolation (e.g. `echo -e "{\"message\": \"$MSG\"}"`) allows arbitrary characters inside variables to break the JSON syntax, leading to potential command execution or data corruption.
**Learning:** This codebase uses bash scripts for agent hooks. String interpolation for JSON is inherently unsafe.
**Prevention:** Always use `jq` with the `--arg` flag (e.g. `jq -n --arg msg "$MSG" '{message: $msg}'`) to construct JSON safely and encode variables properly.
