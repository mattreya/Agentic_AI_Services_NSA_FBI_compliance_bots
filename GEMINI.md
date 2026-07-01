# Project: Agentic AI Services NSA/FBI Compliance Bots

## Overview
This project implements a suite of security agents (Auditor, Guardrail, Identity, Oversight, Evaluator) based on NSA/FBI/CISA guidance for the careful adoption of agentic AI services.

## Project Structure
- `.gemini/agents/`: Contains the definition and instructions for each security agent.
- `agents_config.json`: Master configuration for the agent suite.
- `target_gittree/`: The monitored "target" codebase. This is a separate git repository where the code to be audited and scanned resides.
- `.venv/`: Python virtual environment.

## Bot Operations
The bots are trained to:
1. **Scan:** Regularly inspect `target_gittree/` for security vulnerabilities, policy violations, and unauthorized changes. (Agents must run DAST (Dynamic Application Security Testing) in addition to normal SAST (Static Application Security Testing) during security scans and vulnerability checks).
2. **Monitor:** Track all actions performed by other agents or users within the `target_gittree/`.
3. **Audit:** Maintain a tamper-resistant log of all interactions.

## Workflows
- **Code Audit:** Use `auditor-agent` to scan the `target_gittree/` for compliance.
- **Guardrail Enforcement:** Use `guardrail-agent` to validate any proposed changes to `target_gittree/`.
