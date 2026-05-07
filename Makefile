.PHONY: help setup build deploy restart status logs logs-nginx open dashboard ping teardown stop delete all

APP_IMAGE := minimal-kube-app:latest
NAMESPACE := minimal-kube-app

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

setup: ## Start minikube cluster
	minikube start --driver=docker

build: ## Build Docker image inside minikube
	eval $$(minikube docker-env) && docker build --no-cache -t $(APP_IMAGE) .

deploy: ## Apply all K8s manifests
	kubectl apply -f k8s/namespace.yaml
	kubectl apply -f k8s/

restart: ## Restart deployments to pick up a new image
	kubectl rollout restart deployment/fastapi-app -n $(NAMESPACE)
	kubectl rollout restart deployment/nginx -n $(NAMESPACE)
	kubectl rollout status deployment/fastapi-app -n $(NAMESPACE) --timeout=60s
	kubectl rollout status deployment/nginx -n $(NAMESPACE) --timeout=60s

status: ## Show all resources in the namespace
	kubectl get all -n $(NAMESPACE)

logs: ## Tail FastAPI app logs
	kubectl logs -f -n $(NAMESPACE) -l app=fastapi-app --tail=50

logs-nginx: ## Tail NGINX logs
	kubectl logs -f -n $(NAMESPACE) -l app=nginx --tail=50

open: ## Open the app in the browser via minikube
	minikube service nginx-service -n $(NAMESPACE)

dashboard: ## Open the Kubernetes Dashboard UI
	minikube addons enable dashboard
	minikube dashboard

ping: ## Quick health check via the NGINX service
	@URL=$$(minikube service nginx-service -n $(NAMESPACE) --url 2>/dev/null | head -1) && \
	echo "GET $$URL/api/health" && \
	curl -s "$$URL/api/health" | python3 -m json.tool

teardown: ## Delete the namespace and all its resources
	kubectl delete namespace $(NAMESPACE)

stop: ## Stop minikube cluster
	minikube stop

delete: ## Delete minikube cluster entirely
	minikube delete

all: setup build deploy ## Full setup from scratch
