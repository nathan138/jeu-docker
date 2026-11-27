# Image de base très légère : nginx sur Alpine Linux
FROM nginx:alpine

LABEL description="Cloud Catcher - mini-jeu pour tester Docker"

# Config nginx (ajoute les routes /info et /health)
COPY default.conf /etc/nginx/conf.d/default.conf

# Le jeu tient dans un seul fichier HTML
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

# Docker vérifie toutes les 30 s que le serveur répond
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/health || exit 1
