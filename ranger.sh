#!/bin/bash

set -euo pipefail

####################################
# Variables par défaut
####################################

SOURCE=""
DESTINATION=""
CONFIG="ranger.conf"

DRYRUN=false
VERBOSE=false

LOGFILE="ranger.log"

declare -A EXTENSIONS
declare -A COMPTE

DEBUT=$(date +%s)

####################################
# Fonction aide
####################################

aide() {

cat << EOF

Usage : $0 -s source [options]

Options :

-s dossier_source      dossier à analyser
-d dossier_destination dossier destination
-c fichier_config      configuration
-n                     simulation
-v                     mode verbeux
-h                     aide

EOF

}

####################################
# Journalisation
####################################

journaliser() {

    local message="$1"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "$LOGFILE"

    if $VERBOSE
    then
        echo "$message"
    fi
}

####################################
# Lecture configuration
####################################

charger_config() {

while IFS=: read -r categorie liste
do

    [[ -z "$categorie" ]] && continue

    [[ "$categorie" =~ ^# ]] && continue

    for ext in $liste
    do
        EXTENSIONS["$ext"]="$categorie"
    done

done < "$CONFIG"

}

####################################
# Déterminer catégorie
####################################

categorie_fichier() {

    local fichier="$1"

    local extension="${fichier##*.}"

    extension=$(echo "$extension" | tr '[:upper:]' '[:lower:]')

    if [[ -n "${EXTENSIONS[$extension]:-}" ]]
    then
        echo "${EXTENSIONS[$extension]}"
    else
        echo "Autres"
    fi

}

####################################
# Gestion collisions
####################################

nom_unique() {

    local cible="$1"

    if [ ! -e "$cible" ]
    then
        echo "$cible"
        return
    fi

    local base
    local ext
    local compteur=1

    base="${cible%.*}"
    ext="${cible##*.}"

    while true
    do

        nouveau="${base}_${compteur}.${ext}"

        if [ ! -e "$nouveau" ]
        then
            echo "$nouveau"
            return
        fi

        ((compteur++))

    done

}

####################################
# Traitement principal
####################################

traiter_fichiers() {

    local total=0

    find "$SOURCE" -maxdepth 1 -type f ! -name ".*" | while read -r fichier
    do

        ((total++))

        nom=$(basename "$fichier")

        categorie=$(categorie_fichier "$nom")

        mkdir -p "$DESTINATION/$categorie"

        destination="$DESTINATION/$categorie/$nom"

        destination=$(nom_unique "$destination")

        if $DRYRUN
        then

            echo "[SIMULATION] $nom -> $categorie"

        else

            mv "$fichier" "$destination"

            journaliser "$nom déplacé vers $categorie"

        fi

        ((COMPTE[$categorie]++))

    done

}

####################################
# Lecture options
####################################

while getopts ":s:d:c:nvh" opt
do

case $opt in

s)
    SOURCE="$OPTARG"
    ;;

d)
    DESTINATION="$OPTARG"
    ;;

c)
    CONFIG="$OPTARG"
    ;;

n)
    DRYRUN=true
    ;;

v)
    VERBOSE=true
    ;;

h)
    aide
    exit 0
    ;;

*)
    aide
    exit 1
    ;;

esac

done

####################################
# Validation
####################################

if [ -z "$SOURCE" ]
then
    echo "Erreur : source obligatoire."
    exit 1
fi

if [ ! -d "$SOURCE" ]
then
    echo "Dossier source inexistant."
    exit 1
fi

if [ -z "$DESTINATION" ]
then
    DESTINATION="$SOURCE"
fi

if [ ! -f "$CONFIG" ]
then
    echo "Configuration introuvable."
    exit 1
fi

####################################
# Exécution
####################################

charger_config

traiter_fichiers

FIN=$(date +%s)

DUREE=$((FIN - DEBUT))

echo
echo "========== RÉCAPITULATIF =========="

echo "Durée : ${DUREE} secondes"

total_general=0

for categorie in "${!COMPTE[@]}"
do

    echo "$categorie : ${COMPTE[$categorie]}"

    ((total_general += COMPTE[$categorie]))

done

echo "Total fichiers : $total_general"
