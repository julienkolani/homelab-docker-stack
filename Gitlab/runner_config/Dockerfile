# Utiliser l'image gitlab/gitlab-runner:ubuntu comme image de base
FROM gitlab/gitlab-runner:ubuntu

# Variables d'environnement
ENV DEBIAN_FRONTEND=noninteractive

# Supprimer les anciens paquets Docker (si présents), mettre à jour le système et installer les dépendances
RUN apt-get remove -y docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc || true && \
    apt-get update && \
    apt-get install -y ca-certificates curl gnupg lsb-release && \
    install -m 0755 -d /etc/apt/keyrings && \
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
    tee /etc/apt/sources.list.d/docker.list > /dev/null && \
    apt-get update && \
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN getent group docker || groupadd -g 1000 docker && \
    usermod -aG docker gitlab-runner

# Vérifier l'installation de Docker
RUN docker --version && docker compose --version

