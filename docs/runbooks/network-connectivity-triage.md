# Runbook — Network Connectivity Triage

## Purpose

Provide a repeatable first-response workflow for network connectivity incidents. This runbook is designed for ticket-based remote support where the engineer must collect evidence, communicate clearly, and escalate with enough context.

## Scope

Use this runbook when a user, system, or monitoring tool reports:

- Cannot reach a website, API, server, printer, router, firewall, or internal service.
- Intermittent connectivity.
- High latency or packet loss.
- DNS resolution problems.
- Suspected routing or firewall issue.

## Required information

Before troubleshooting, capture:

- Reporter / affected user or system
- Source IP / hostname
- Destination IP / hostname / URL
- Time the issue started
- Is the issue constant or intermittent?
- Is it affecting one user, one site, or multiple sites?
- Recent changes: firewall, DNS, routing, ISP, VPN, endpoint, server, deployment

## Triage steps

### 1. Confirm the symptom

Ask or verify:

- What exactly fails?
- What error is visible?
- Does the issue happen from one device or multiple devices?
- Is there a known working comparison point?

### 2. Check local network status

Commands:

```bash
ip addr
ip route
```

Windows equivalents:

```powershell
ipconfig /all
route print
```

Evidence to collect:

- IP address
- Gateway
- DNS servers
- VPN status
- Interface status

### 3. Test DNS resolution

```bash
nslookup example.com
dig example.com
```

Evidence to collect:

- Does the hostname resolve?
- Which DNS server answered?
- Is the resolved IP expected?

### 4. Test reachability

```bash
ping -c 4 <destination>
```

If ICMP is blocked, do not assume the service is down. Continue with port checks.

### 5. Test route path

```bash
traceroute <destination>
```

Windows:

```powershell
tracert <destination>
```

Look for:

- Route stops
- Sudden latency jumps
- ISP or upstream path changes
- Internal firewall or routing boundary

### 6. Test application port

```bash
nc -vz <host> <port>
```

Examples:

```bash
nc -vz app.example.com 443
nc -vz 10.0.0.5 22
```

Windows alternative:

```powershell
Test-NetConnection app.example.com -Port 443
```

### 7. Review logs and monitoring

Check:

- Device status
- Interface errors
- Firewall denies
- VPN tunnel state
- DNS server logs
- Service/application logs
- Recent alerts

### 8. Determine likely category

Classify the issue as one of:

- Endpoint/local configuration
- DNS issue
- Routing issue
- Firewall/security policy issue
- ISP/upstream issue
- Server/service issue
- Authentication/VPN issue
- Unknown, needs escalation

## Ticket update template

```text
Current status:
- Source:
- Destination:
- Impact:
- Start time:

Evidence collected:
- IP/gateway/DNS:
- DNS resolution:
- Ping/reachability:
- Route test:
- Port test:
- Logs/monitoring:

Initial assessment:
- Likely category:
- Suspected cause:

Next action:
- Action owner:
- ETA or follow-up time:
```

## Escalation criteria

Escalate when:

- Multiple users or sites are affected.
- There is packet loss or high latency across an upstream path.
- Firewall or routing changes require privileged access.
- A production service is unreachable.
- The incident exceeds SLA or requires vendor/ISP support.

## Resolution documentation

After resolution, document:

- Root cause
- Fix applied
- Evidence that service is restored
- Preventive action
- Whether a monitoring check or knowledge-base article should be added
