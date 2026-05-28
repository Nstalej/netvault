# NetVault — Network Monitoring, Auditing & AI-Assisted Support

NetVault is an open-source portfolio project for **network monitoring, infrastructure auditing, and AI-assisted technical support workflows**. It is designed around real operational needs: documenting devices, checking network health, collecting evidence, reviewing audit results, and turning recurring incidents into reusable runbooks.

This repository demonstrates applied experience in **network/infrastructure support, Python tooling, Docker-based deployment, technical documentation, and AI-assisted operations**.

## Why this project matters

Network and infrastructure teams often need clear answers to questions like:

- Which devices are active, reachable, or failing?
- What changed in the environment?
- Are configuration, connectivity, or audit checks passing?
- What evidence should be attached to a support ticket?
- Can an AI assistant help summarize findings without replacing engineering judgment?

NetVault explores that workflow through a practical support-oriented platform.

## Core capabilities

- **Network device inventory** — register and organize routers, switches, firewalls, servers, and infrastructure endpoints.
- **Health and audit workflows** — collect status checks and audit evidence for operational visibility.
- **SNMP, SSH, and REST connector direction** — support for common infrastructure integration patterns.
- **Web dashboard** — operational views for devices, audit status, topology, and alerts.
- **Docker-first deployment** — local or server-based deployment using Docker Compose.
- **MCP / AI-ready architecture** — expose infrastructure context to AI tools for summarization, diagnostics, and support workflows.
- **Technical documentation focus** — guides, API notes, and runbook-style support material.

## Portfolio relevance

This project is positioned for roles such as:

- Technical Support Engineer
- Network Support Engineer
- Infrastructure Support Specialist
- Cloud / Linux Support Engineer
- NOC Analyst or Technical Operations Analyst
- Support Operations / Knowledge Base Specialist
- AI Automation Specialist for technical operations

It shows the ability to combine:

- Network troubleshooting fundamentals
- Structured documentation
- Python backend development
- Dockerized services
- Dashboard-based operational visibility
- AI-assisted support concepts

## Architecture

```text
[Support Engineer / AI Assistant]
              |
              v
        [MCP Server / API]
              |
              v
        [Core Engine]
      /       |       \
     v        v        v
[Devices] [Audits] [Alerts]
     |        |        |
     v        v        v
[SNMP/SSH] [Database] [Dashboard]
```

## Repository structure

```text
netvault/
├── core/                 # Python backend, API, engine, database, dashboard
├── frontend/             # React/Vite frontend
├── agents/               # Remote agent concepts, including Windows AD agent
├── docs/                 # Quickstart, API docs, setup guides, support material
├── scripts/              # Verification, setup, seed, and helper scripts
├── tests/                # Unit, integration, and e2e test structure
├── docker-compose.yml    # Docker deployment entry point
└── requirements.txt      # Python dependencies
```

## Quick start

### 1. Clone

```bash
git clone https://github.com/Nstalej/netvault.git
cd netvault
```

### 2. Configure environment

```bash
cp .env.example .env
# Edit .env with local ports, timezone, credentials, and secrets.
```

### 3. Launch with Docker Compose

```bash
docker compose up -d
```

### 4. Open dashboard

```text
http://localhost:8080
```

If you deploy on a remote host, replace `localhost` with the server IP or DNS name.

## Development setup

```bash
# Create environment
python -m venv .venv
source .venv/bin/activate  # Windows Git Bash / Linux / macOS

# Install dependencies
pip install -r requirements.txt
pip install -r requirements-dev.txt

# Run locally
python -m core.main
```

Alternative Conda workflow:

```bash
conda env create -f environment.yml
conda activate netvault
python -m core.main
```

## Verification

```bash
pytest
python scripts/verify_api.py
python scripts/verify_device_manager.py
python scripts/verify_ssh_parsers.py
```

## Example support workflow

1. A device or network segment is reported as degraded.
2. NetVault collects device status, recent checks, and audit evidence.
3. The support engineer reviews dashboard data and logs.
4. Findings are summarized into a ticket-ready incident note.
5. A recurring issue becomes a documented runbook.
6. An AI assistant can help draft explanations, but the engineer validates the diagnosis.

## Documentation

- [Quickstart guide](docs/guides/quickstart.md)
- [API endpoints](docs/api/endpoints.md)
- [Windows AD agent guide](agents/windows_ad/README.md)
- [Portfolio support case study](docs/portfolio-support-case-study.md)

## Roadmap

- Improve sample data and demo deployment instructions.
- Add more realistic network troubleshooting examples.
- Expand runbook documentation for DNS, latency, port reachability, and device availability.
- Add screenshots or demo GIFs of the dashboard.
- Add CI checks for backend tests and documentation linting.
- Improve MCP tools for incident summarization and support-ticket drafting.

## About

Created by [Alejandro Castillo](https://github.com/Nstalej), Electronic Engineer focused on network/infrastructure support, technical documentation, troubleshooting, and AI-assisted automation.
