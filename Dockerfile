# -----------------------------------------------------------------------------
# Dockerfile for Chiaki (Client PS Remote Play)
# -----------------------------------------------------------------------------

FROM ubuntu:22.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        chiaki \
    && rm -rf /var/lib/apt/lists/*

# -----------------------------------------------------------------------------
# User config
# -----------------------------------------------------------------------------
RUN useradd -m -u 1000 -s /bin/bash appuser

USER appuser

ENV HOME=/home/appuser
WORKDIR /home/appuser

CMD ["chiaki"]
