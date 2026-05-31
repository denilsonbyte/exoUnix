#!/bin/bash

LOCK="/tmp/serveur.lock"

# Vérification du verrou
if [ -e "$LOCK" ]; then
    echo "Erreur : serveur déjà lancé."
    exit 1
fi

touch "$LOCK"

cleanup() {

    rm -f "$LOCK"

    echo
    echo "Arrêt propre du serveur."

    exit 0
}

trap cleanup SIGINT SIGTERM

echo "Serveur démarré (PID $$)"

while true
do
    echo "Heure actuelle : $(date '+%H:%M:%S')"
    sleep 2
done
