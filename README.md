# Cloud Catcher : mini-jeu pour tester Docker

Un mini-jeu web en un seul fichier HTML, servi par `nginx:alpine`. Il sert à tester le déploiement d'une app Docker sur une VM cloud.
Le but : attraper les gouttes 💧 et éviter les éclairs ⚡. Le bas de la page indique quel conteneur a répondu.

## Déploiement en une ligne (sur la VM Ubuntu/Debian)
```bash
rm -rf jeu-docker && git clone https://github.com/nathan138/jeu-docker.git && bash jeu-docker/setup-vm.sh
```
Cette commande :
1. télécharge le code ;
2. installe Docker s'il n'est pas déjà là ;
3. construit l'image `cloud-catcher` ;
4. lance le conteneur `jeu` sur le port 8080, en remplaçant l'ancien s'il existe ;
5. vérifie que le jeu répond.

Tu peux la relancer autant de fois que tu veux.

## Jouer depuis son PC (tunnel SSH, aucun port à ouvrir)
```powershell
ssh -L 8080:localhost:8080 azureuser@IP_DE_LA_VM
```
Ensuite, ouvre http://localhost:8080. Laisse la fenêtre ouverte ; `Ctrl+C` ferme le tunnel.

## Contenu
| Fichier | Rôle |
|---|---|
| `index.html` | Le jeu (HTML, CSS et JS, sans dépendance) |
| `default.conf` | Config nginx, avec `/info` (ID du conteneur) et `/health` (renvoie `ok`) |
| `Dockerfile` | Construit l'image : `nginx:alpine` + config + jeu |
| `docker-compose.yml` | Une autre façon de lancer le jeu : `docker compose up -d --build` |
| `setup-vm.sh` | Le script de déploiement lancé par la ligne ci-dessus |

## Commandes utiles (sur la VM)
```bash
sudo docker ps                 # conteneurs lancés
sudo docker logs -f jeu        # logs nginx en direct
curl localhost:8080/health     # renvoie "ok"
curl localhost:8080/info       # ID du conteneur
sudo docker exec -it jeu sh    # ouvrir un shell dans le conteneur
sudo docker rm -f jeu          # arrêter et supprimer le jeu
```
