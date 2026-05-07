# minimal-kube-app

A hands-on Kubernetes learning stack: FastAPI + HTMX + NGINX + Minikube.

![Frontend](docs/front.png)

## Architecture

```
Browser → [NGINX Service (NodePort :30080)] → [NGINX Pod] → [FastAPI Service (ClusterIP :8000)] → [FastAPI Pods x2]
```

| Component       | Role               | Image                  |
|-----------------|--------------------|------------------------|
| FastAPI         | Application server | `minimal-kube-app:latest`  |
| Jinja2 + HTMX   | Template engine    | (bundled in app)       |
| NGINX           | Reverse proxy      | `nginx:1.27-alpine`    |
| Minikube        | Local K8s cluster  | —                      |

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [uv](https://docs.astral.sh/uv/)

## Quick Start

```bash
# Full setup: start minikube, build image, deploy to cluster
make all

# Open the app in the browser
make open

# Open the Kubernetes Dashboard UI
make dashboard
```

## Makefile Commands

```
make help          Show all available commands
make setup         Start minikube cluster
make build         Build Docker image inside minikube
make deploy        Apply all K8s manifests
make restart       Restart deployments to pick up a new image
make status        Show all resources in the namespace
make logs          Tail FastAPI app logs
make logs-nginx    Tail NGINX logs
make open          Open the app in the browser via minikube
make dashboard     Open the Kubernetes Dashboard UI
make ping          Quick health check via the NGINX service
make teardown      Delete the namespace and all its resources
make stop          Stop minikube cluster
make delete        Delete minikube cluster entirely
make all           Full setup from scratch
```

## Development Workflow

```bash
# Edit code in src/minimal_kube_app/

# Rebuild and redeploy
make build
make restart

# Check status
make status

# Tail logs
make logs
```

## Project Structure

```
minimal-kube-app/
├── src/minimal_kube_app/
│   ├── main.py              # FastAPI app entrypoint
│   ├── routes.py            # Route handlers (Controller)
│   ├── models.py            # Data models (Model)
│   └── templates/           # Jinja2 + HTMX templates (View)
│       ├── base.html
│       ├── index.html
│       └── partials/
│           └── ping.html
├── k8s/
│   ├── namespace.yaml       # minimal-kube-app-app namespace
│   ├── app-deployment.yaml  # FastAPI Deployment (2 replicas)
│   ├── app-service.yaml     # ClusterIP Service
│   ├── nginx-configmap.yaml # NGINX reverse proxy config
│   ├── nginx-deployment.yaml
│   └── nginx-service.yaml   # NodePort Service
├── Dockerfile
├── Makefile
└── pyproject.toml
```

## Cleanup

```bash
# Remove all resources but keep the cluster
make teardown

# Stop the cluster (can restart later with make setup)
make stop

# Delete everything
make delete
```
