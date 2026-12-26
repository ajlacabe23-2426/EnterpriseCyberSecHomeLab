# Incident 001 | Nginx outage and recovery

**Resolved · Controlled exercise · 26 December 2026**

We deliberately stopped the Nginx container in a Windows workstation lab running Ubuntu 24.04 under WSL2. The lab page became unavailable, while Uptime Kuma stayed online and recorded the failure and recovery. The exercise affected only the local lab.

## What the monitor measured

The **Lab 01 - Nginx** monitor sent an HTTP request to `http://web/` over the Docker Compose network every 20 seconds. It used a five-second timeout and zero retries. A separate request from Ubuntu tested the published endpoint at `http://127.0.0.1:8080/`.

## Timeline

All times are UTC. The dashboard displayed times six hours behind the UTC timestamps captured in the shell.

| Time | Source | Observation |
| --- | --- | --- |
| 11:07:04 | Kuma | Baseline check returned HTTP 200 OK. |
| 11:07:20 | Compose and curl | After `docker compose stop web` completed, the loopback connection failed. |
| 11:07:24 | Kuma | The first failed check was timestamped Down with `timeout of 5000ms exceeded`. |
| 11:07:51 | Compose | `docker compose start web` completed. The first local request reset, then a retry returned HTTP 200. |
| 11:08:04 | Kuma | The monitor returned to Up with HTTP 200 OK. |

## Findings

- **40 seconds of monitor-reported downtime.** The Down and Up events were two polling intervals apart. The stop and start commands completed 31 seconds apart. Neither measurement establishes the exact duration of HTTP unavailability.
- **The failed check was timestamped four seconds after the stop.** The request had a five-second timeout, so the event timestamp alone cannot establish when an operator saw the alert. External notification delivery was not tested.
- **The restart needed verification.** The initial reset showed why container startup alone was insufficient. A successful local retry and a passing check from Kuma confirmed recovery over both paths.

## Repeat the drill

From the [lab directory](../), confirm both services are healthy with `sudo docker compose ps`. Keep Kuma open and verify a successful check before stopping the web service.

1. Run `sudo docker compose stop web` and record the UTC time with `date -u`.
2. Confirm the local failure with `curl -I http://127.0.0.1:8080/` and watch for Down in Kuma.
3. Restore the service with `sudo docker compose start web` even if the monitor misses the outage.
4. Repeat the local request and confirm the next HTTP 200 in Kuma. Record the two recovery times separately.

A 60-second polling interval could miss this outage entirely if the service recovered between checks. For the next exercise, keep the 20-second interval and record the notification receipt time independently.
