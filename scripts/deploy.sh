#!/bin/bash
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1
git pull
docker build -t projet-final .
docker rm -f site
docker run -d --name site -p 8081:80 projet-final

