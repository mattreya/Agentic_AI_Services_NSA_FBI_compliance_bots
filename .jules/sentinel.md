## 2024-05-13 - [HIGH] Fix JSON injection in git hook
**Vulnerability:** JSON injection vulnerability in `.gemini/hooks/check_git.sh` due to using `echo -e` string interpolation to construct JSON payloads. If the `MESSAGE` variable contained unescaped double quotes, it could lead to malformed JSON or inject arbitrary keys.
**Learning:** Bash hooks generating JSON outputs are prone to injection vulnerabilities when using raw string interpolation for variables.
**Prevention:** Always use `jq` with the `--arg` flag for safe JSON construction in bash scripts to securely handle variables and escape characters automatically.
