# DevOps Intern Final — devops-intern-final

**Author:** Shruti Jha  
**Date:** 2025-10-04

## Project Overview
This repository contains a small, end-to-end DevOps workflow using open-source tools: Linux scripting, Docker, GitHub Actions (CI), Nomad (job deployment), and Grafana Loki (logging). The goal is to provide a drop-in folder you can push to GitHub and run locally.

## Contents
- `hello.py` — simple Python app that prints "Hello, DevOps!"
- `scripts/sysinfo.sh` — basic Linux script that prints whoami, date, and disk usage (executable).
- `Dockerfile` — containerizes `hello.py`.
- `.github/workflows/ci.yml` — GitHub Actions workflow that runs `python hello.py` on every push.
- `nomad/hello.nomad` — Nomad job file to run the Docker container (type = "service").
- `monitoring/loki_setup.txt` — notes on running Loki (Docker) and viewing logs.
- `mlflow/dummy_mlflow.py` — (optional) logs a dummy experiment to MLflow.

---

## Quick start (local, minimal)
1. Clone or extract this repo.
2. Run the Python script:
```bash
python3 hello.py
```
You should see: `Hello, DevOps!`

3. Make the shell script executable and run:
```bash
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh
```

4. Build & run Docker image:
```bash
docker build -t devops-intern-final:latest .
docker run --rm devops-intern-final:latest
```

5. Run CI locally (example): after pushing to GitHub, GitHub Actions will run automatically (see `.github/workflows/ci.yml`).
   - CI Badge:  
```md
[![CI](https://github.com/shruti1128/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/shruti1128/devops-intern-final/actions/workflows/ci.yml)
```

6. Nomad (run job locally)
- If you have Nomad + Docker installed locally:
```bash
# Build image locally first
docker build -t devops-intern-final:latest .
# Start Nomad dev agent (example)
nomad agent -dev
# Run the job
nomad job run nomad/hello.nomad
# Check status
nomad job status hello
```

7. Loki (logs)
Follow `monitoring/loki_setup.txt` for a quick Docker command to run Loki and view logs with `curl` or Grafana.

---

## Notes / Next steps
- To publish the Docker image for Nomad clusters that don't share your local Docker daemon, push the image to Docker Hub under your username and update `nomad/hello.nomad` image field.  
  Example:  
  ```hcl
  image = "shruti1128/devops-intern-final:latest"
  ```
- CI badge already set with username `shruti1128`.
