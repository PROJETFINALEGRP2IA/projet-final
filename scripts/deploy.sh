#!/bin/bash
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1
git pull
docker build -t projet-final .
docker rm -f site
docker run -d --name site -p 8081:80 projet-final
if curl -fs --retry 10 --retry-delay 1 --retry-all-errors http://localhost:8081 >/dev/null; then
    echo "Déploiement réussi"
else
    echo "Échec du déploiement"
    exit 1
fi
