## 2025-10-24 - JSON Injection in Bash Hook Scripts
**Vulnerability:** Bash hook scripts (like `.gemini/hooks/check_git.sh`) used `echo -e` string interpolation to construct JSON responses directly.
**Learning:** This approach is vulnerable to JSON injection if variables like `$MESSAGE` contain unescaped quotes or newlines. While the input source might seem controlled, defensive programming principles dictate we shouldn't rely on string interpolation for format-sensitive output like JSON.
**Prevention:** Use `jq -n --arg varName "$varValue" '{key: $varName}'` or similar tools to safely construct JSON in bash scripts instead of string interpolation.
