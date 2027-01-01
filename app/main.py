"""Minimal service that the pipeline builds, scans and deploys."""
from fastapi import FastAPI

app = FastAPI(title="devsecops-pipeline")


@app.get("/")
def root():
    return {"service": "devsecops-pipeline"}


# Used later by Kubernetes liveness and readiness probes
@app.get("/health")
def health():
    return {"status": "ok"}
