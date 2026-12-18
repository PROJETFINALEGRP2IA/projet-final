# Dockerfile du projet final : site servi par Apache dans Docker

# Image officielle : Apache + PHP 8.4
FROM php:8.4-apache

# Copie uniquement le dossier site/ dans le dossier publié par Apache
COPY site/ /var/www/html/

# Documente le port 80 utilisé par Apache
EXPOSE 80