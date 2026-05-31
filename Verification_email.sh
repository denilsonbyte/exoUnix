#!/bin/bash

valider_email() {

    local email="$1"

    if [[ "$email" =~ ^([a-zA-Z0-9._%+-]+)@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]
    then
        echo "${BASH_REMATCH[1]}"
        return 0
    fi

    return 1
}

read -p "Adresse email : " entree

if local_part=$(valider_email "$entree")
then
    echo "Email valide, utilisateur : $local_part"
else
    echo "Email invalide"
fi
