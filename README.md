# Homelab Docker Stack

Stack complète de services auto-hébergés déployée avec Docker Compose pour un environnement lab on-premises.

## Services inclus

- **GitLab CE** — Forge logicielle avec runner intégré
- **JupyterLab** — Environnement de notebooks Python
- **Overleaf** — Éditeur LaTeX collaboratif
- **Rocket.Chat** — Serveur de messagerie
- **Portainer** — Interface de gestion des conteneurs
- **SitesHubs** — Portail interne généré par Jinja2

## Stack technique

- Docker Compose, Nginx
- GitLab, Overleaf, Rocket.Chat, Portainer

## Utilisation

```bash
# Démarrer un service
docker compose -f Gitlab/compose.yml up -d
docker compose -f Overleaf/docker-compose.yml up -d
```

## Sécurité

Les clés privées (`*.key`) sont exclues du dépôt.
