# Projet final : déploiement d'un site Docker avec Linux et GitHub

Site PHP servi par Apache dans un conteneur Docker.

Projet réalisé en équipe pour le module Linux et Docker.

## Description
Ce projet présente la mise en place, la conteneurisation et le déploiement d'un site web PHP avec Docker, Apache et Linux. Le code source est versionné et collaboratif grâce à Git et GitHub.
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


## Les scripts

### scripts/deploy.sh

Ce script automatise le déploiement du site :
- Se place à la racine du dépôt.
- Récupère les dernières modifications avec git pull.
- Reconstruit l'image Docker projet-final.
- Supprime l'ancien conteneur site.
- Lance un nouveau conteneur sur le port 8081.
- Vérifie que le site répond avec curl.
- Affiche un message de réussite ou d'échec.

### scripts/stats.sh

Ce script analyse les journaux du conteneur Docker.
Il accepte un nom de conteneur en argument et utilise site par défaut.

Il affiche :
- Le nombre total de requêtes HTTP.
- Le nombre d'erreurs 404.
- L'adresse IP la plus active.
- La page la plus demandée.

Il affiche une erreur si le conteneur n'existe pas ou n'a reçu aucune visite.

## Répartition du travail

| Membre | Tâches | Pull requests |
|---|---|---|
| Sephorabongoo | Site, deploy.sh, workflow Docker, titre du README | #10, #13, #14 |
| faolazidadidi | Dockerfile, stats.sh, README | #15 et les PR des issues #5, #6, #8 |

Chaque Pull Request est relue par l'autre membre : demande de modification, correction, approbation, puis Squash and merge.
