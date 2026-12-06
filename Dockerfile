FROM python:3.11-slim@sha256:7032841967d07aa3353905945dc186901c89b6b319c61425f4439f677a4a8a34
LABEL maintainer="student@emich.edu"
LABEL description="IA 462 Lab 4 - Supply-Chain-Hardened App"

RUN groupadd --system appgroup && \
    useradd  --system --gid appgroup --home /app --shell /usr/sbin/nologin appuser

WORKDIR /app
COPY --chown=appuser:appgroup requirements.lock ./requirements.txt
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        'libssl3t64=3.5.10-1~deb13u1' \
        'openssl=3.5.10-1~deb13u1' \
        'openssl-provider-legacy=3.5.10-1~deb13u1' \
        'libzstd1=1.5.7+dfsg-1+deb13u1' && \
    rm -rf /var/lib/apt/lists/* && \
    python -m pip install --no-cache-dir --require-hashes -r requirements.txt && \
    python -m pip uninstall -y setuptools
COPY --chown=appuser:appgroup app/ ./app/

USER appuser
EXPOSE 5000
CMD ["python3", "app/app.py"]