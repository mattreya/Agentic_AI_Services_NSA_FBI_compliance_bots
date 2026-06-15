## 2025-06-15 - Prevent JSON Injection in Shell Scripts

**Vulnerability:** Found a shell script (`.gemini/hooks/check_git.sh`) manually constructing JSON strings using `echo -e` and string interpolation (`$MESSAGE`). This allows an attacker to inject arbitrary JSON elements, break the structure, or inject malicious payloads if the variables contain quote characters or newlines.
**Learning:** Shell script variables injected directly into JSON templates risk invalidating or exploiting the JSON structure since strings aren't properly escaped automatically by bash.
**Prevention:** Use `jq` with the `--arg` flag for safe JSON construction in bash scripts. This ensures all values are safely escaped before being inserted into the JSON object.
