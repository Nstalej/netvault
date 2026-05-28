# Pull Request Checklist

## Summary

- 

## Type of change

- [ ] Documentation only
- [ ] Bug fix
- [ ] Feature
- [ ] Security hardening
- [ ] Refactor / maintenance

## Validation

- [ ] `ruff check .`
- [ ] `ruff format --check .`
- [ ] `pytest -m "not e2e"`
- [ ] Security-sensitive change reviewed with `bandit` / `pip-audit`

## Security review

- [ ] No secrets, credentials, private device data, or sensitive logs are committed
- [ ] New/changed dependencies are justified
- [ ] Auth, credential storage, network execution, and audit-log changes are called out
- [ ] Documentation/runbooks are updated if operational behavior changed
