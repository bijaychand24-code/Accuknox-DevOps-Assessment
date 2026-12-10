# Problem 1 – Wisecow Application Deployment

## Project Overview

This project demonstrates containerization and Kubernetes deployment of the Wisecow application with an automated CI/CD pipeline using GitHub Actions.

The application displays random cow fortunes through a web interface.

## Technologies Used

- Linux
- Docker
- Docker Hub
- Kubernetes
- Minikube
- Git and GitHub
- GitHub Actions
- NGINX Ingress
- TLS/HTTPS

## Project Structure

```text
wisecow/
├── Dockerfile
├── .dockerignore
├── wisecow.sh
├── README.md
└── k8s/
    ├── deployment.yaml
    ├── service.yaml
    └── ingress.yaml
```

## 1. Dockerization

Created a Dockerfile to containerize the Wisecow application.

Build the image:

```bash
docker build -t wisecow:latest .
```

Run the container:

```bash
docker run -d \
  --name wisecow-test \
  -p 4499:4499 \
  wisecow:latest
```

Test the application:

```bash
curl -i http://localhost:4499
```

## 2. Kubernetes Deployment

The application is deployed on Minikube using Kubernetes manifests.

Apply deployment:

```bash
kubectl apply -f k8s/deployment.yaml
```

Apply service:

```bash
kubectl apply -f k8s/service.yaml
```

Check deployment:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

The deployment is configured with two replicas and resource requests and limits.

## 3. CI/CD Pipeline

GitHub Actions automates the build and deployment process.

Pipeline workflow:

1. Trigger on changes to `wisecow/` or the workflow file on the `main` branch.
2. Checkout source code.
3. Set up Docker Buildx.
4. Authenticate with Docker Hub using GitHub Secrets.
5. Build the Docker image.
6. Push `latest` and commit-SHA tagged images to Docker Hub.
7. Run the deployment job on a self-hosted GitHub Actions runner.
8. Pull the image and load it into Minikube.
9. Update the Kubernetes Deployment.
10. Verify the rollout.

### Required GitHub Secrets

Configure these repository secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Never store Docker Hub credentials directly in source code.

## 4. HTTPS Configuration

NGINX Ingress Controller is enabled in Minikube.

A Kubernetes TLS Secret is used to configure HTTPS for the local hostname:

```text
wisecow.local
```

Apply Ingress:

```bash
kubectl apply -f k8s/ingress.yaml
```

Check Ingress:

```bash
kubectl get ingress
```

**Note:** The project uses a self-signed TLS certificate for local testing. It is not a publicly trusted certificate.

## 5. Useful Verification Commands

```bash
kubectl get pods
kubectl get deployments
kubectl get services
kubectl get ingress
kubectl rollout status deployment/wisecow
```

Check Minikube:

```bash
minikube status
kubectl get nodes
```

## Conclusion

This project demonstrates practical DevOps skills, including Docker containerization, Kubernetes deployment, CI/CD automation, Docker Hub image publishing, self-hosted runners, and HTTPS configuration using NGINX Ingress.

