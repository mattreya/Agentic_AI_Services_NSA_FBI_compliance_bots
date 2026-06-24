## 2026-06-24 - [JSON Injection in Bash Script]
**Vulnerability:** Found a JSON injection vulnerability in `.gemini/hooks/check_git.sh` where a bash script was constructing JSON for Gemini CLI using unsafe string interpolation (`echo -e "{\"key\": \"$MESSAGE\"}"`).
**Learning:** Bash variables inserted directly into JSON strings can easily break the JSON format or allow for injection if the variable contains double quotes or other special characters. This pattern is particularly dangerous when the script's output is parsed by another tool or agent.
**Prevention:** Always use `jq` with the `--arg` flag for safely constructing JSON in bash scripts to prevent JSON injection vulnerabilities.
