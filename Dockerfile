# Stage 1: install dependencies into an isolated venv
FROM python:3.12-slim AS builder
RUN python -m venv /opt/venv
COPY requirements.txt .
RUN /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

# Stage 2: runtime image with only the venv and app code
FROM python:3.12-slim
WORKDIR /srv
COPY --from=builder /opt/venv /opt/venv
COPY app/ ./app/

# Numeric non-root UID and GID, so Kubernetes can verify runAsNonRoot
USER 10001:10001

ENV PATH="/opt/venv/bin:$PATH" PYTHONDONTWRITEBYTECODE=1
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
