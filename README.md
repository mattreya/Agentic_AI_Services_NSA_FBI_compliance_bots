# Agentic AI Services NSA/FBI Compliance Bots

This repository implements a specialized suite of AI security agents designed according to the **"Careful Adoption of Agentic AI Services"** guidance (NSA, FBI, CISA). 

The goal of this project is to provide a robust framework for monitoring, auditing, and securing AI agents operating within a sensitive codebase.

## 🚀 Getting Started

### 1. Prerequisites
- Python 3.10+
- [Gemini CLI](https://github.com/google/gemini-cli) installed and configured.

### 2. Setup
Clone this repository and initialize the environment:
```bash
# The setup is already performed in this workspace
source .venv/bin/activate
/commands reload
```

### 3. The Target Codebase (`target_gittree/`)
This project operates on a "target" codebase located in the `target_gittree/` directory.
- **Before use:** You must pull or clone the repository you wish to scan into this folder.
- **Automation:** A built-in hook will automatically prompt you to sync the repository whenever you start a new session if the directory is empty or out of date.

## 🤖 The Security Bots

You can interact with the security suite using custom slash commands. Each bot has a specific role based on federal security guidance:

| Command | Bot | Role |
| :--- | :--- | :--- |
| `/auditor` | **Auditor Agent** | Continuous monitoring, log auditing, and detecting privilege drift. |
| `/guardrail` | **Guardrail Agent** | Enforces safety policies and "do-not-do" rules. |
| `/identity` | **Identity Agent** | Manages agent identities and enforces mTLS/authentication. |
| `/oversight` | **Oversight Agent** | Human-in-the-loop validation and quarantine management. |
| `/evaluator` | **Evaluator Agent** | Output validation and sandboxed testing of agent actions. |

## 🛠 Usage Examples

**Scan the target codebase for vulnerabilities:**
```text
/auditor analyze the files in target_gittree/ for hardcoded secrets. Make sure you also run DAST security in addition to the normal SAST vulnerabilities.
```

**Validate a proposed change against safety policies:**
```text
/guardrail verify if adding a new shell execution script to target_gittree/ violates policy.
```

**Request human oversight for a sensitive operation:**
```text
/oversight review the quarantine logs for the last 24 hours.
```

## 🔒 Security & Compliance
This suite is built to mitigate risks such as "confused deputy" attacks, unauthorized privilege escalation, and black-box decision making in agentic workflows.
