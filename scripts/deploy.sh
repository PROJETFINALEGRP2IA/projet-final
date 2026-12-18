#!/bin/bash
# Se place à la racine du dépôt, ou s'arrête si c'est impossible
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1
# Récupère les dernières modifications
git pull
# Reconstruit l'image Docker
docker build -t projet-final .
# Supprime l'ancien conteneur
docker rm -f site
# Lance le nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final
# Vérifie que le site répond, avec 10 tentatives à 1 seconde d'écart
if curl -fs --retry 10 --retry-delay 1 --retry-all-errors http://localhost:8081 >/dev/null; then
    # Annonce la réussite
    echo "Déploiement réussi"
else
    # Annonce l'échec
    echo "Échec du déploiement"
    # Quitte avec un code d'erreur
    exit 1
fi
