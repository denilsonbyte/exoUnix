#!/bin/bash

# Vérification du nombre d'arguments
if [ $# -ne 2 ]; then
    echo "Erreur : vous devez fournir exactement 2 chaînes."
    exit 1
fi

chaine1="$1"
chaine2="$2"

if [ "$chaine1" = "$chaine2" ]; then
    echo "EGALES"
elif [ ${#chaine1} -eq ${#chaine2} ]; then
    echo "MEME_LONGUEUR"
else
    echo "DIFFERENTES"
fi

