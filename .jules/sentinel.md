## 2025-05-31 - [JSON Injection Prevention in Hooks]
**Vulnerability:** Bash scripts generating JSON for the Gemini CLI via string interpolation (echo -e with variables).
**Learning:** If user-controlled input or complex paths exist in the variables used to construct JSON, it could lead to broken JSON or malicious JSON injection payloads.
**Prevention:** Always use jq --arg to safely construct JSON payloads in bash scripts instead of string interpolation.
