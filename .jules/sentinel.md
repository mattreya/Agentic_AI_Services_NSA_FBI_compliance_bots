## 2026-05-29 - Missing DAST Checks
**Vulnerability:**
Security scans were previously only relying on Static Application Security Testing (SAST). SAST analyzes source code to find vulnerabilities, but it cannot find vulnerabilities that are only visible during runtime (like authentication issues, runtime configuration errors, and some injection flaws).

**Learning:**
Always run DAST (Dynamic Application Security Testing) in addition to normal SAST during security scans and vulnerability checks to ensure comprehensive security coverage, finding both static code issues and runtime vulnerabilities.

**Prevention:**
Updated `GEMINI.md` and `.gemini/agents/auditor-agent.md` to explicitly require running DAST alongside SAST during security scans.
