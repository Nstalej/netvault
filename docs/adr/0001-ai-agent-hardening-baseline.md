# 0001. AI-agent hardening baseline

Date: 2026-05-28

## Status

Accepted

## Context

NetVault is a technical portfolio and infrastructure-support project. It may process device outputs, credentials, logs, topology data, and operational documentation. AI-assisted development increases the need for explicit boundaries around untrusted input, tool use, repository permissions, and automated checks.

## Decision

NetVault will keep a lightweight AI-agent hardening baseline in the repository:

- project instructions in `AGENTS.md`
- project-scoped agent deny rules in `.claude/settings.json`
- security scan workflow in `.github/workflows/security.yml`
- PR/issue templates with security prompts
- CODEOWNERS review routing
- Dependabot updates for Python and GitHub Actions
- operating checklist in `docs/ai-agent-hardening-checklist.md`

## Consequences

- PRs should be easier to review consistently.
- Dependency and secret risks should surface earlier.
- AI-generated or AI-assisted changes have clearer boundaries.
- Security-sensitive changes may take slightly longer because additional checks are expected.
