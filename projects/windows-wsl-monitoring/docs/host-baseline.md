# Windows/WSL2 lab — host baseline and next progression

**Checkpoint:** 2026-12-28  
**Current status:** WSL is present (operator confirmation); Linux distro/version, WSL version, installed packages, current services and resource capacity remain NOT_RUN / unverified.
**Scope:** existing local Windows/WSL2 monitoring lab. No Mac/UTM migration or Windows domain deployment is asserted.

The prior [Incident 001 report](incident.md) records a controlled local Nginx outage and recovery on 2026-12-26. That dated report is not evidence that the service is healthy on the current workstation.

## Gate 1 — inventory before installing anything

From Windows PowerShell:

```powershell
wsl --list --verbose
```

Confirm the intended Linux distribution and whether VERSION is 2. From its Linux terminal:

```bash
cat /etc/os-release
uname -m
free -h
df -h /
command -v docker || echo Docker-not-installed
docker compose version
```

A missing Docker or Compose command is a finding, not a reason to reinstall the distribution. Record only the distro/version, architecture, available RAM, free disk and package availability. Do not copy host identifiers, usernames, LAN details, tokens or credentials to the public repository. Do not change WSL configuration until the inventory is reviewed.

## Gate 2 — revalidate the existing monitoring stack

Only after identifying the intended WSL2 instance and checking resources, use the [existing lab instructions](../README.md). Review the launcher and setup script before execution: setup installs packages if Docker is absent and pulls images. Do not run a second Compose project with the same name, remove Docker volumes, unregister WSL or replace the Linux installation.

From the monitoring exercise directory, when Docker and Compose are available:

```bash
sudo docker compose config -q
sudo docker compose ps
```

If the lab already exists and both services are running, check the local endpoints `http://127.0.0.1:8080/` and `http://127.0.0.1:3001/`. Confirm that the web monitor checks `http://web/` on the Compose network. Keep both published ports on loopback. Do not enable LAN or internet exposure.

**Gate:** record service state, loopback health, and actual monitor configuration. Missing components are blockers to address one at a time. No outage drill until the baseline is healthy.

## Gate 3 — complete a repeatable SOC-style exercise

Repeat [Incident 001](incident.md) against only the owned web container. Capture UTC start/stop/recovery observations and distinguish service availability from monitoring detection time. Confirm recovery even if the monitor misses the outage. Do not test external systems or send notifications to third parties. The earlier incident report is the reference, not a substitute for fresh evidence.

## Next learning progression (planned)

1. Linux host identity and least-privilege review: read-only account/group and service inventory; document scope before changing permissions.
2. Local defensive telemetry: generate a harmless tagged event and trace it through a verified logging path, if one is available. Do not assume WSL2 shares the historic SEC01/UBUNTU01 network.
3. Later, evaluate isolated Windows Server/AD and domain-client roles on a measured resource budget. WSL is not a Windows domain controller or a replacement for a full Windows guest.

Run only the components needed for the lesson and observe actual free memory and disk before allocating additional VM resources. Preserve earlier Mac/UTM and Windows V1 records separately.

## Evidence record (fill only after execution)

| Check | Result | Evidence / blocker |
| --- | --- | --- |
| Windows WSL distro/version | NOT_RUN | |
| Linux OS/architecture/resources | NOT_RUN | |
| Docker / Compose availability | NOT_RUN | |
| Compose config and service health | NOT_RUN | |
| Monitor observes healthy web service | NOT_RUN | |
| Controlled outage and recovery retest | NOT_RUN | |
| Linux identity review | NOT_RUN | |

Outcome: PREPARED / awaiting operator evidence. No runtime changes made by this documentation checkpoint. No credentials, identifying screenshots or bulk logs should be committed.


## Operator-reported WSL baseline

Observed from the user's terminal screenshot after running the inventory commands:

- Ubuntu 24.04.5 LTS (Noble), distribution name `Ubuntu-24.04`.
- `x86_64` architecture.
- WSL reported version 2 from the Windows `wsl --list --verbose` output.
- Linux memory snapshot: 5.8 GiB total, 5.0 GiB available; 2.0 GiB swap.
- Root filesystem snapshot: 1007 GiB total, 951 GiB available.
- Docker CLI path: `/usr/bin/docker`.
- Docker Compose: `2.40.3+ds1-0ubuntu1~24.04.1`.
- Docker daemon accessibility, running containers, compose project health and exercise files: **NOT_RUN**.

These are point-in-time values from the user's screenshot, not measurements taken by the agent. No service was started, stopped or modified for this inventory. Next check Docker daemon access with `docker ps`; then locate and inspect the existing monitoring exercise before starting anything.


## Docker socket access check

The user ran `docker ps` in Ubuntu and received **permission denied** while connecting to `unix:///var/run/docker.sock`. This confirms the client found the socket path but does not prove the Docker daemon is healthy or that any containers exist. User-level access and daemon response via `sudo` remain NOT_RUN. Next diagnostic: `sudo docker ps`. Do not change socket permissions or add the user to the docker group as part of this diagnosis.
