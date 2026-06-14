## 2025-02-28 - [CRITICAL] Prevent JSON Injection via `echo -e` in Bash Scripts
**Vulnerability:** Bash script constructing JSON dynamically with `echo -e` and string interpolation, risking JSON injection if payload contains unescaped special characters.
**Learning:** Found string-concatenated JSON output vulnerable in `.gemini/hooks/check_git.sh`. Even if `$MESSAGE` comes from internal errors, if input strings carry malicious input containing quotes (e.g. from git remote fetch URLs), we can expose command injection to systems consuming the API.
**Prevention:** Always use `jq -n --arg key "value"` for safe JSON construction in Bash.
