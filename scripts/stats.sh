#!/bin/bash
# Usage : ./scripts/stats.sh [nom-du-conteneur]  (par défaut : site)
# Nom du conteneur : premier argument, "site" par défaut
CONTENEUR="${1:-site}"

# Vérifier que le conteneur existe
if ! docker inspect "$CONTENEUR" > /dev/null 2>&1; then
  # Message d'erreur clair si le conteneur n'existe pas
  echo "Erreur : le conteneur '$CONTENEUR' n'existe pas."
  # Arrêt avec un code d'erreur
  exit 1
fi

# Lire le journal du conteneur (messages de démarrage écartés)
LOGS=$(docker logs "$CONTENEUR" 2>/dev/null)

# Ne garder que les lignes de requêtes HTTP
REQUETES=$(echo "$LOGS" | grep ' HTTP/')

# Arrêt si aucune visite n'a été enregistrée
if [ -z "$REQUETES" ]; then
  echo "Erreur : le conteneur '$CONTENEUR' n'a reçu aucune visite."
  exit 1
fi


# Nombre de requêtes : une ligne par requête
NB_REQUETES=$(echo "$REQUETES" | wc -l)

# Nombre d'erreurs 404 : le champ 9 est le code de réponse
NB_404=$(echo "$REQUETES" | cut -d' ' -f9 | grep -c '^404$')

# IP la plus active : champ 1, comptée puis triée, on garde la première
IP_TOP=$(echo "$REQUETES" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)

# Page la plus demandée : champ 7, même principe
PAGE_TOP=$(echo "$REQUETES" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)


# Afficher le bilan
echo "Requêtes : $NB_REQUETES"
echo "Erreurs 404 : $NB_404"
echo "IP la plus active : $IP_TOP"
echo "Page la plus demandée : $PAGE_TOP"