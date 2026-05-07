from fastapi import FastAPI
from minimal_kube_app.routes import router

app = FastAPI(title="Minimal Kube")
app.include_router(router)


def main():
    import uvicorn
    uvicorn.run("minimal_kube_app.main:app", host="0.0.0.0", port=8000, reload=True)
