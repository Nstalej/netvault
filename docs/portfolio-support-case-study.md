# Portfolio Case Study — AI-Assisted Network Support Workflow

## Context

NetVault is a portfolio project that models how a technical support or infrastructure team can collect network evidence, review device health, and convert repeated incidents into documented runbooks.

The goal is not to replace an engineer. The goal is to make support work clearer, faster, and easier to document.

## Problem

In many small and mid-sized environments, network incidents are handled manually:

- Device information is spread across spreadsheets, notes, and memory.
- Evidence is collected differently by each technician.
- Tickets often lack consistent diagnostics.
- Recurring issues are solved repeatedly instead of becoming reusable runbooks.
- AI tools are useful, but they need structured operational context.

## Proposed workflow

1. Register infrastructure devices and relevant metadata.
2. Run basic reachability, status, and audit checks.
3. Store results in a structured backend.
4. Display operational state in a dashboard.
5. Expose selected context to an MCP/AI layer.
6. Use AI assistance to summarize evidence, draft ticket notes, and suggest next diagnostic steps.
7. Convert validated solutions into reusable runbooks.

## Support engineer responsibilities

A support engineer using this workflow would:

- Validate device status and recent changes.
- Confirm whether the issue is network, device, DNS, routing, firewall, service, or user-side.
- Attach relevant evidence to the ticket.
- Escalate with a clear summary when needed.
- Document the final resolution.

## Example incident summary

**Issue:** Users report intermittent access to an internal service.

**Initial checks:**

- Device reachability confirmed from monitoring host.
- DNS resolution verified.
- Latency above baseline during affected period.
- No complete outage detected.
- Firewall status requires manual review.

**Ticket-ready summary:**

> The affected service appears reachable, but latency is elevated compared with the expected baseline. DNS resolution is working. No full outage was detected from the monitoring host. Recommended next steps: review firewall/session logs, validate upstream link utilization, and compare the affected time window against recent configuration changes.

## Skills demonstrated

- Network troubleshooting workflow design
- Technical support evidence collection
- Python backend structure
- Docker-based deployment model
- Dashboard-oriented operational visibility
- Technical documentation and runbook writing
- AI-assisted support process design

## Recruiter note

This project is intended to demonstrate readiness for remote roles in:

- Technical Support Engineering
- Network / Infrastructure Support
- Cloud or Linux Support
- NOC / Technical Operations
- Support Operations and Knowledge Base Documentation
- AI Automation for technical teams
