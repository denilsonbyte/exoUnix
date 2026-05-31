#!/bin/bash

# Vérification des arguments
if [ $# -ne 1 ]; then
    echo "Usage : $0 fichier"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "Erreur : fichier introuvable."
    exit 1
fi

# Tableau associatif
declare -A freq

# Lecture mot par mot
while read -r ligne
do
    for mot in $ligne
    do
        mot=$(echo "$mot" | tr -d '[:punct:]')
        mot=$(echo "$mot" | tr '[:upper:]' '[:lower:]')

        if [ -n "$mot" ]; then
            ((freq[$mot]++))
        fi
    done
done < "$1"

# Affichage trié par fréquence décroissante
for mot in "${!freq[@]}"
do
    echo "$mot ${freq[$mot]}"
done | sort -k2 -nr
