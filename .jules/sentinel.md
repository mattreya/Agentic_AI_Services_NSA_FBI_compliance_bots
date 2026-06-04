## 2026-06-04 - [Fix JSON Injection Vulnerability]
**Vulnerability:** Found a JSON injection vulnerability in `.gemini/hooks/check_git.sh` where `echo -e` string interpolation was used to construct a JSON output string.
**Learning:** String interpolation for JSON construction is unsafe and allows an attacker to inject characters that manipulate the resulting JSON structure, potentially leading to command injection or other security breaches when the output is parsed by the downstream consumer.
**Prevention:** Use `jq` with the `--arg` flag (e.g. `jq -n --arg msg "$MESSAGE" '{"message": $msg}'`) for safe JSON creation instead of string interpolation in shell scripts.
