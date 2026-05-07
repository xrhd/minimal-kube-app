import os
import socket
from datetime import datetime, timezone
from pydantic import BaseModel


class PodInfo(BaseModel):
    hostname: str
    timestamp: str
    version: str = "0.1.0"

    @classmethod
    def current(cls) -> "PodInfo":
        return cls(
            hostname=socket.gethostname(),
            timestamp=datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC"),
        )


class StackComponent(BaseModel):
    name: str
    role: str
    icon: str
    status: str = "Running"


STACK = [
    StackComponent(name="FastAPI", role="Application Server", icon="[app]"),
    StackComponent(name="Jinja2 + HTMX", role="Template Engine", icon="[view]"),
    StackComponent(name="NGINX", role="Reverse Proxy", icon="[proxy]"),
    StackComponent(name="Kubernetes", role="Orchestrator", icon="[k8s]"),
    StackComponent(name="Minikube", role="Local Cluster", icon="[node]"),
]
