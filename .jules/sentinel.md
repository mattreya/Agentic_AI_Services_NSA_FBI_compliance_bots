## 2026-05-13 - JSON injection vulnerability in bash script
**Vulnerability:** A bash script was manually constructing JSON output using string interpolation (`echo -e "{\n  \"systemMessage\": \"⚠️  $MESSAGE\",...`), which is susceptible to JSON injection if `$MESSAGE` contains characters like quotes or newlines.
**Learning:** To safely construct JSON in bash scripts, use `jq` with the `--arg` flag. This ensures the variables are correctly escaped and treated as strings, preventing JSON injection vulnerabilities.
**Prevention:** Always use tools like `jq` or Python's `json` module when generating JSON in shell scripts instead of manually concatenating or interpolating strings.
