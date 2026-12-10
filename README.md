# AccuKnox DevOps Assessment

A hands-on DevOps assessment demonstrating containerization, Kubernetes deployment, CI/CD automation, HTTPS configuration, and Linux shell scripting.

## Projects Overview

| Problem | Description | Technologies |
|---|---|---|
| Problem 1 | Wisecow Application Deployment | Docker, Kubernetes, Minikube, GitHub Actions |
| Problem 2 | Linux Automation Scripts | Bash, Linux, curl |

---

# Problem 1 – Wisecow Application Deployment

## Overview

Containerized and deployed the Wisecow application using Docker and Kubernetes, with an automated CI/CD pipeline using GitHub Actions.

### Technologies

- Docker and Docker Hub
- Kubernetes and Minikube
- GitHub Actions
- Self-hosted GitHub Actions Runner
- NGINX Ingress Controller
- TLS/HTTPS
- Linux

### Key Implementations

- Created a Dockerfile to containerize the Wisecow application.
- Built and published Docker images to Docker Hub.
- Deployed the application on Minikube.
- Configured Kubernetes Deployment with two replicas.
- Created a NodePort Service.
- Automated image build and push using GitHub Actions.
- Automated Minikube deployment through a self-hosted runner.
- Configured NGINX Ingress with TLS for local HTTPS testing.

### Kubernetes Resources

- Deployment
- Service
- Ingress
- TLS Secret

### Project Location

`wisecow/`

[View Problem 1 Documentation](wisecow/README.md)

---

# Problem 2 – Bash Shell Scripting

Developed two Bash scripts to automate Linux system monitoring and application availability checks.

## 1. System Health Monitor

File: `problem-2/system_health.sh`

Features:

- Displays system date and hostname.
- Checks system uptime.
- Displays CPU load average.
- Monitors memory and swap usage.
- Checks disk usage.
- Displays top five CPU-consuming processes.

Run:

```bash
chmod +x problem-2/system_health.sh
./problem-2/system_health.sh
```

## 2. Application Health Checker

File: `problem-2/app_health_checker.sh`

Features:

- Checks HTTP and HTTPS application URLs.
- Follows HTTP redirects.
- Displays HTTP response status codes.
- Reports application UP or DOWN.
- Handles connection failures and timeouts.
- Returns appropriate exit codes.

Run:

```bash
chmod +x problem-2/app_health_checker.sh

./problem-2/app_health_checker.sh https://example.com
```

Example output:

```text
APPLICATION HEALTH CHECK
URL: https://example.com
Status: UP
HTTP Code: 200
```

Requirements:

- Linux
- Bash
- curl

[View Problem 2 Documentation](problem-2/README.md)

---

# CI/CD Workflow

The Problem 1 GitHub Actions pipeline follows this process:

```text
Developer Push
      |
      v
GitHub Repository
      |
      v
GitHub Actions
      |
      v
Build Docker Image
      |
      v
Push Image to Docker Hub
      |
      v
Self-hosted Runner
      |
      v
Load Image into Minikube
      |
      v
Update Kubernetes Deployment
      |
      v
Verify Deployment Rollout
```

### GitHub Secrets

Configure the following repository secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Never expose credentials in source code or commit TLS private keys.

---

# Repository Structure

```text
Accuknox-DevOps-Assessment/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── wisecow/
│   ├── Dockerfile
│   ├── .dockerignore
│   ├── wisecow.sh
│   ├── README.md
│   └── k8s/
│       ├── deployment.yaml
│       ├── service.yaml
│       └── ingress.yaml
│
├── problem-2/
│   ├── README.md
│   ├── system_health.sh
│   └── app_health_checker.sh
│
└── README.md
```

---

# Learning Outcomes

Through this assessment, I gained practical experience in:

- Linux administration and Bash scripting.
- Docker image creation and container management.
- Kubernetes deployments and services.
- Minikube local Kubernetes environments.
- GitHub Actions CI/CD automation.
- Docker Hub image publishing.
- Self-hosted CI/CD runners.
- NGINX Ingress and TLS configuration.
- Application health monitoring.

---

## Author

**Bijay Chand**

GitHub: [bijaychand24-code](https://github.com/bijaychand24-code)

LinkedIn: [Bijay Chand](https://linkedin.com/in/bijaychand)

Portfolio: [bijaychand.me](https://bijaychand.me)

---

**Project:** AccuKnox DevOps Assessment  
**Focus:** Docker | Kubernetes | CI/CD | Linux | Bash Scripting
