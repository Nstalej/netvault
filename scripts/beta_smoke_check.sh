#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

printf '\n== NetVault beta smoke check ==\n'
printf 'Repo: %s\n' "$ROOT_DIR"
printf 'Python: '
python --version

printf '\n[1/4] Python compile check\n'
python -m compileall core scripts tests >/tmp/netvault_compile.log
printf 'OK: compileall passed\n'

printf '\n[2/4] Health integration tests\n'
pytest tests/integration/test_health.py -q

printf '\n[3/4] Frontend production build\n'
(cd frontend && npm run build)

printf '\n[4/4] Git working tree status\n'
git status --short

printf '\nSmoke check finished.\n'
