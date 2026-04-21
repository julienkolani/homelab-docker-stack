#!/bin/bash

# Variables
GITLAB_URL="https://gitlab-ce.server.net/"
RUNNER1_TOKEN="glrt-s2Vh1MVe4Z6p2TLxumD1"
RUNNER2_TOKEN="glrt-s8YGC7GTUsxJBdoWMRbz"
TLS_CA_FILE="/runner_ssl/ca.crt"

set -e

# Assurez-vous que le socket Docker a les bonnes permissions
chmod 666 /var/run/docker.sock

# Exécutez la commande originale du conteneur
exec "$@"


# Fonction pour enregistrer un runner
register_runner() {
  local runner_name=$1
  local registration_token=$2
  
  echo "Enregistrement de $runner_name..."
  docker exec -it $runner_name gitlab-runner register \
    --non-interactive \
    --url "$GITLAB_URL" \
    --registration-token "$registration_token" \
    --executor "shell" \
    --description "$runner_name" \
    --tag-list "shell,linux" \
    --run-untagged="true" \
    --locked="false" \
    --tls-ca-file "$TLS_CA_FILE"

  if [ $? -eq 0 ]; then
    echo "$runner_name enregistré avec succès."
  else
    echo "Erreur lors de l'enregistrement de $runner_name."
    exit 1
  fi
}

# Fonction pour ajouter gitlab-runner au groupe Docker
add_user_to_docker_group() {
  local runner_name=$1
  
  echo "Ajout de l'utilisateur gitlab-runner au groupe docker dans $runner_name..."
  docker exec -it $runner_name sh -c "addgroup docker || true" # Création du groupe Docker si non existant
  docker exec -it $runner_name sh -c "usermod -aG docker gitlab-runner"
  
  if [ $? -eq 0 ]; then
    echo "Utilisateur gitlab-runner ajouté au groupe docker dans $runner_name."
  else
    echo "Erreur lors de l'ajout de l'utilisateur gitlab-runner au groupe docker dans $runner_name."
    exit 1
  fi
}

# Enregistrer et configurer runner1
register_runner "runner1" "$RUNNER1_TOKEN"
add_user_to_docker_group "runner1"

# Enregistrer et configurer runner2
register_runner "runner2" "$RUNNER2_TOKEN"
add_user_to_docker_group "runner2"
