#!/bin/bash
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