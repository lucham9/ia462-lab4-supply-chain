FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7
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