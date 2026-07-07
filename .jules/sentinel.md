## 2026-05-13 - JSON Injection Vulnerability in Shell Scripts
**Vulnerability:** Constructing JSON in bash scripts using string interpolation (e.g. `echo -e "{\"key\": \"$VALUE\"}"`) creates JSON injection risks if the string contains quotes, newlines, or other control characters.
**Learning:** This repo contains bash scripts that output JSON to interface with the Gemini CLI. We must use safe JSON construction methods.
**Prevention:** Always use `jq` with the `--arg` flag to pass bash variables into JSON templates, which handles all necessary escaping automatically.
