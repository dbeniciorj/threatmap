FROM dbenicio/jenkins:latest

USER root

ENV THREATMAP_VENV=/opt/threatmap-venv \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /opt/threatmap-src

RUN apk add --no-cache python3 py3-pip py3-virtualenv

COPY pyproject.toml setup.py README.md requirements.txt ./
COPY threatmap ./threatmap

RUN python3 -m virtualenv "${THREATMAP_VENV}" \
    && "${THREATMAP_VENV}/bin/pip" install --upgrade pip setuptools wheel \
    && "${THREATMAP_VENV}/bin/pip" install --no-cache-dir . \
    && ln -sf /usr/bin/python3 /usr/local/bin/python \
    && ln -sf "${THREATMAP_VENV}/bin/threatmap" /usr/local/bin/threatmap \
    && chown -R jenkins:jenkins "${THREATMAP_VENV}" /opt/threatmap-src

USER jenkins
WORKDIR /app
