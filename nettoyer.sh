#!/bin/bash

force=false

while getopts ":f" opt
do
    case $opt in
        f)
            force=true
            ;;
        *)
            echo "Usage : $0 [-f] dossier jours"
            exit 1
            ;;
    esac
done

shift $((OPTIND - 1))

if [ $# -ne 2 ]; then
    echo "Usage : $0 [-f] dossier jours"
    exit 1
fi

dossier="$1"
jours="$2"

find "$dossier" -type f -mtime +"$jours" | while read -r fichier
do

    if $force; then
        rm -f "$fichier"
        echo "Supprimé : $fichier"
    else
        read -p "Supprimer $fichier ? (o/n) : " rep

        if [[ "$rep" =~ ^[oOyY]$ ]]; then
            rm -f "$fichier"
            echo "Supprimé."
        fi
    fi

done
