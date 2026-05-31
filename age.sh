#!/bin/bash

# Année courante
annee_courante=$(date +%Y)

# Demande à l'utilisateur son année de naissance
read -p "Entrez votre année de naissance : " naissance

# Validation : entier entre 1900 et l'année courante
if ! [[ "$naissance" =~ ^[0-9]+$ ]]; then
    echo "Erreur : veuillez saisir un nombre entier."
    exit 1
fi

if (( naissance < 1900 || naissance > annee_courante )); then
    echo "Erreur : année invalide."
    exit 1
fi

# Calcul de l'âge
age=$((annee_courante - naissance))

echo "Vous avez $age ans."

# Catégorie
if (( age < 18 )); then
    echo "Statut : Mineur"
elif (( age < 65 )); then
    echo "Statut : Adulte"
else
    echo "Statut : Senior"
fi
