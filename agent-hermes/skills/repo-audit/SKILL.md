---
name: repo-audit
description: Inspect a project directory in /sandbox for exposed secrets, missing tests, and Dockerfile best practices.
version: 0.1.0
required_environment_variables: []
required_credential_files: []
---

# Repository Audit Workflow

When the user asks to audit a codebase in `/sandbox`:
1. List all files excluding `.git` and `.venv`.
2. Scan for hardcoded API keys or `.env` files.
3. Summarize findings in a concise markdown checklist.
