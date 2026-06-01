## 2024-05-17 - Prevent JSON Injection in Bash Scripts
**Vulnerability:** Bash scripts generating JSON outputs using string interpolation (e.g., `echo -e "{\"message\": \"$MESSAGE\"}"`) are vulnerable to JSON injection if the interpolated variable contains unescaped characters like quotes or backslashes. This was observed in `.gemini/hooks/check_git.sh`.
**Learning:** String manipulation tools in Bash are inadequate for safely constructing JSON. Interpolation should never be used where input can potentially break JSON structural syntax.
**Prevention:** Always use `jq` with the `--arg` flag (e.g., `jq -n --arg msg "$MESSAGE" '{"message": $msg}'`) to securely construct JSON. `jq` correctly handles escaping special characters automatically.
