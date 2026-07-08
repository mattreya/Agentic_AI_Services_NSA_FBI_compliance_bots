## 2024-05-13 - [Fix JSON injection in hook script]
**Vulnerability:** Found a JSON injection risk in `.gemini/hooks/check_git.sh` where user-controlled output (or dynamically generated variables like `$MESSAGE`) was interpolated directly into a JSON string via `echo -e`.
**Learning:** This repo utilizes Bash hooks to return JSON back to a parent CLI/Agent. String concatenation to build JSON in bash is inherently risky and can easily lead to malformed output or injection attacks if special characters (like quotes or backslashes) are present.
**Prevention:** Always use `jq` with the `--arg` flag to safely construct JSON in bash scripts, ensuring that variables are properly escaped and the resulting JSON is structurally valid.
