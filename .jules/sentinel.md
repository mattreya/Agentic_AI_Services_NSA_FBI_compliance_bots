## 2024-06-29 - Prevent JSON Injection in Bash Scripts
**Vulnerability:** Constructing JSON in bash scripts using echo and string interpolation (e.g., `echo "{\"message\": \"$MESSAGE\"}"`) allows command or JSON injection if the user input (`$MESSAGE`) contains unescaped quotes or JSON control characters.
**Learning:** Shell script variables injected directly into JSON templates break the JSON structure and can introduce vulnerabilities.
**Prevention:** Always use `jq` with the `--arg` flag (e.g., `jq -n --arg msg "$MESSAGE" '{message: $msg}'`) to safely escape bash variables when generating JSON payloads.
