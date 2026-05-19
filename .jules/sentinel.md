## Sentinel Knowledge Base
## 2026-05-19 - JSON Injection in Shell Scripts
**Vulnerability:** Unsanitized variables in bash script creating JSON output.
**Learning:** `echo -e` string interpolation into JSON templates is highly vulnerable to JSON injection.
**Prevention:** In bash scripts, use `${VAR//\"/\\\"}` to escape quotes, but ideally use `jq --arg` to construct JSON if available.
