# Homelab Docker Stack

A self-hosted infrastructure stack deployed with Docker Compose. Services include GitLab CE with runners, JupyterLab, Overleaf (collaborative LaTeX editor), Rocket.Chat messaging server, and Portainer container management. Designed for an on-premises lab environment.

## Features

- GitLab CE with custom runner configuration
- JupyterLab with custom Dockerfile and Python dependencies
- Overleaf self-hosted collaborative LaTeX editor
- Rocket.Chat messaging server with Nginx reverse proxy
- Portainer container management UI
- SitesHubs: dynamic HTML hub page with Nginx and Jinja2 templating

## Tech Stack

- Docker Compose
- GitLab CE
- JupyterLab
- Overleaf (community edition)
- Rocket.Chat
- Portainer
- Nginx
- Python (Jinja2, PyYAML)

## Setup

Each service has its own directory with a `compose.yml` or `docker-compose.yml` file.

```bash
cd Gitlab
docker compose up -d

cd ../Jupyter
docker compose up -d

# Repeat for each service directory
```

Set environment variables in a `.env` file in each service directory before starting.

## Project Structure

```
Gitlab/             # GitLab CE + runner configuration
Jupyter/            # JupyterLab with custom image
Overleaf/           # Overleaf self-hosted instance
Rocketchat/         # Rocket.Chat + Nginx config
Portainer/          # Portainer container management
SitesHubs/          # Hub landing page (Nginx + Jinja2)
```
