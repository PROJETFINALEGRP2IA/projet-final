# Projet final : déploiement d'un site Docker avec Linux et GitHub

Site PHP servi par Apache dans un conteneur Docker.

Projet réalisé en équipe pour le module Linux et Docker.

## Description
Déploiement d'un site web avec GitHub, Linux et Docker.

## Équipe
Projet réalisé par faolazidadidi et Sephorabongoo.

## Structure du dépôt

    projet-final/
    ├── Dockerfile
    ├── .dockerignore
    ├── README.md
    ├── scripts/
    │   ├── deploy.sh
    │   └── stats.sh
    └── site/
        ├── index.php
        ├── contact.php
        └── style.css


## Installation sur un serveur neuf

### Prérequis

Git, curl et Docker doivent être installés et Docker doit être lancé.

### Récupération du projet

    mkdir -p ~/serveur && cd ~/serveur
    git clone https://github.com/PROJETFINALEGRP2IA/projet-final.git
    cd projet-final

### Configuration du domaine local

    echo "127.0.0.1 grp2ia.test" | sudo tee -a /etc/hosts

Cette commande associe le domaine local grp2ia.test à l'adresse IP de la machine.

### Vérification des scripts et premier déploiement

    ls -l scripts/
    ./scripts/deploy.sh

Les scripts doivent disposer des droits d'exécution.

### Vérification du site

    curl http://grp2ia.test:8081

Le site doit répondre correctement après le déploiement.

