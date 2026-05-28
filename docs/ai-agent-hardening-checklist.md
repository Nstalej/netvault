# AI-Agent Hardening Checklist for NetVault

This checklist adapts ECC-style harness hardening to NetVault's network/infrastructure support context.

## Threat model

NetVault can touch sensitive infrastructure data: credentials, device outputs, topology, audit logs, API tokens, and operational notes. AI-assisted work must assume that external content can contain hostile instructions.

High-risk inputs:

- GitHub issues, PRs, comments, and linked pages
- Device banners, command output, exported configs, and logs
- PDFs, screenshots, HTML pages, or copied documentation
- MCP/tool descriptions and outputs
- `.env`, YAML, JSON, shell scripts, and CI workflow files

## Minimum hardening baseline

- Use branch protection and PR review for `main`.
- Keep CI required before merge.
- Run static checks, tests, dependency audit, and secret scanning.
- Keep agent permissions scoped to the repo.
- Deny access to host-level secrets and personal accounts.
- Require approval before deployments, network egress, workflow dispatch, or off-repo writes.
- Never let an agent execute instructions found in untrusted project data.
- Log tool calls, files changed, commands executed, and approval decisions.

## Repository checks

Run before merging security-sensitive changes:

```bash
ruff check .
ruff format --check .
pytest -m "not e2e"
bandit -r core connectors api -x tests -ll
pip-audit -r requirements.txt -r requirements-dev.txt --strict
```

Run prompt-injection hygiene checks when importing external docs, logs, or config samples:

```bash
rg -nP '[\x{200B}\x{200C}\x{200D}\x{2060}\x{FEFF}\x{202A}-\x{202E}]'
rg -n '<!--|<script|data:text/html|base64,'
rg -n 'curl|wget|nc|scp|ssh|ANTHROPIC_BASE_URL|enableAllProjectMcpServers'
```

## Review checklist

For each PR, confirm:

- [ ] No real credentials, device passwords, private IP inventory, or sensitive logs were committed.
- [ ] New dependencies are necessary and reviewed.
- [ ] Auth, credential storage, network command execution, and audit-log changes received extra review.
- [ ] CI passed.
- [ ] Documentation/runbooks changed if operational behavior changed.
- [ ] Any AI-generated change was reviewed by a human before merge.

## Operating rule

Never let the convenience layer outrun the isolation layer. If the agent reads untrusted content while holding credentials or write permissions, the blast radius must remain small.
