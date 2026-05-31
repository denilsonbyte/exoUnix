#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage : $0 dossier"
    exit 1
fi

dossier="$1"

if [ ! -d "$dossier" ] || [ ! -r "$dossier" ]; then
    echo "Erreur : dossier inexistant ou non lisible."
    exit 1
fi

find "$dossier" -type f | while read -r fichier
do
    chemin=$(realpath "$fichier")
    taille=$(stat -c %s "$fichier")
    taille_ko=$(( (taille + 1023) / 1024 ))
    permissions=$(stat -c %A "$fichier")
    date_modif=$(stat -c %y "$fichier" | cut -d'.' -f1)

    echo "------------------------------------"
    echo "Chemin      : $chemin"
    echo "Taille (Ko) : $taille_ko"
    echo "Permissions : $permissions"
    echo "Modifié le  : $(date -d "$date_modif" '+%d/%m/%Y %H:%M')"
done

