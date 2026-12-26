# Lab 01 | Detect and recover from a web outage

After restarting Windows, double-click Start-Lab.cmd. It checks for Ubuntu 24.04, installs it if missing, then runs setup.sh inside Ubuntu. Complete any first-run Linux account prompts locally. If Ubuntu asks you to complete account setup separately, run wsl -d Ubuntu-24.04 in Terminal, create your account, exit and retry the launcher.

The script uses Ubuntu packages for Docker and Compose. It downloads Nginx and Uptime Kuma from Docker Hub. Use a network where those downloads are permitted. Open http://127.0.0.1:8080 and follow the exercise. Set a unique local admin password in Kuma. No public access or router changes are needed.

## Operations

Open Terminal in this folder and run wsl -d Ubuntu-24.04. Check that pwd shows the lab folder. Run these commands in Ubuntu.

- Inspect services with sudo docker compose ps
- Watch memory use with sudo docker stats --no-stream
- Review events with sudo docker compose logs --tail 50
- Stop the lab with sudo docker compose stop
- Resume with sudo docker compose up -d or rerun the launcher

Kuma stores its database in a Docker volume inside Ubuntu. Removing the volume or unregistering Ubuntu destroys that data. Git only tracks the lab files. The 60 GB storage budget is a planning target. Check usage with sudo docker system df.

## Portfolio notes

Record the experiment in docs/incident.md. Keep credentials and private network details out of screenshots. The repository stays local.
