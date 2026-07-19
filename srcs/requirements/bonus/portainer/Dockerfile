FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y wget tar ca-certificates && \
    rm -rf /var/lib/apt/lists/*
    
WORKDIR /opt/portainer


RUN wget https://github.com/portainer/portainer/releases/download/2.39.5/portainer-2.39.5-linux-amd64.tar.gz -O portainer.tar.gz && \
    tar -xvf portainer.tar.gz && \
    rm portainer.tar.gz

ENTRYPOINT ["/opt/portainer/portainer/portainer"]