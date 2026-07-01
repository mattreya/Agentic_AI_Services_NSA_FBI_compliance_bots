## 2024-07-01 - JSON Injection in Shell Script
**Vulnerability:** A shell script (`.gemini/hooks/check_git.sh`) was vulnerable to JSON injection because it constructed a JSON response via `echo -e` and directly interpolated string variables. If those variables contained unescaped double quotes or backslashes, it could lead to invalid JSON or injection of arbitrary JSON fields.
**Learning:** Shell script string interpolation for building JSON objects is inherently unsafe.
**Prevention:** Always use `jq` with the `--arg` flag (e.g., `jq -n --arg var "value" '{ key: $var }'`) when dynamically constructing JSON strings in bash scripts to ensure variables are properly escaped and safe from injection attacks.
