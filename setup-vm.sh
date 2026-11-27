#!/usr/bin/env bash
# Lancé sur la VM par deploy.ps1 : installe Docker si besoin, construit l'image et (re)lance le jeu.
set -euo pipefail
cd "$(dirname "$0")"

echo "==> 1/4 Docker"
if ! command -v docker >/dev/null 2>&1; then
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker "$USER"
else
  echo "Docker est déjà installé : $(docker --version)"
fi

echo "==> 2/4 Build de l'image"
sudo docker build -t cloud-catcher .

echo "==> 3/4 Lancement du conteneur"
sudo docker rm -f jeu >/dev/null 2>&1 || true
sudo docker run -d -p 8080:80 --name jeu --restart unless-stopped cloud-catcher

echo "==> 4/4 Vérification"
for i in $(seq 1 10); do
  if curl -fsS localhost:8080/health >/dev/null 2>&1; then
    echo "OK : le jeu répond sur le port 8080 (conteneur $(curl -fsS localhost:8080/info))"
    exit 0
  fi
  sleep 1
done
echo "ERREUR : le jeu ne répond pas. Logs :" >&2
sudo docker logs jeu >&2
exit 1
