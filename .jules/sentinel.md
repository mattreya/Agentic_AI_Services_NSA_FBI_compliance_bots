## 2024-06-25 - Fix JSON Injection Vulnerability in check_git.sh
**Vulnerability:** Found a JSON injection vulnerability in `.gemini/hooks/check_git.sh` where a shell variable (`$MESSAGE`) was directly interpolated into a JSON string using `echo -e`. An attacker could theoretically manipulate this string to inject malicious JSON fields or break the JSON structure.
**Learning:** Shell script variables should never be directly embedded into JSON strings using echo or printf, as they might contain characters (like quotes or newlines) that break the JSON syntax or lead to injection vulnerabilities.
**Prevention:** Always use `jq` with the `--arg` flag to pass variables securely when constructing JSON in shell scripts. `jq` handles escaping correctly, preventing any form of injection.
