from fastapi import APIRouter, Request
from fastapi.responses import HTMLResponse
from fastapi.templating import Jinja2Templates
from pathlib import Path

from minimal_kube_app.models import PodInfo, STACK

templates = Jinja2Templates(directory=Path(__file__).parent / "templates")

router = APIRouter()


@router.get("/", response_class=HTMLResponse)
async def index(request: Request):
    pod = PodInfo.current()
    return templates.TemplateResponse(
        request=request,
        name="index.html",
        context={"pod": pod, "stack": STACK},
    )


@router.get("/api/health")
async def health():
    pod = PodInfo.current()
    return {"status": "ok", "pod": pod.model_dump()}


@router.get("/api/ping", response_class=HTMLResponse)
async def ping(request: Request):
    pod = PodInfo.current()
    return templates.TemplateResponse(
        request=request,
        name="partials/ping.html",
        context={"pod": pod},
    )
