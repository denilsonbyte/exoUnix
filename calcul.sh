#!/bin/bash

# Vérification du nombre d'arguments
if [ $# -ne 3 ]; then
    echo "Usage : $0 nombre1 operateur nombre2"
    exit 1
fi

a="$1"
op="$2"
b="$3"

# Vérification des entiers
if ! [[ "$a" =~ ^-?[0-9]+$ && "$b" =~ ^-?[0-9]+$ ]]; then
    echo "Erreur : les opérandes doivent être des entiers."
    exit 1
fi

case "$op" in
    "+")
        echo "$((a + b))"
        ;;
    "-")
        echo "$((a - b))"
        ;;
    "*")
        echo "$((a * b))"
        ;;
    "/")
        if [ "$b" -eq 0 ]; then
            echo "Erreur : division par zéro."
            exit 1
        fi
        echo "$((a / b))"
        ;;
    "%")
        if [ "$b" -eq 0 ]; then
            echo "Erreur : modulo par zéro."
            exit 1
        fi
        echo "$((a % b))"
        ;;
    *)
        echo "Opérateur invalide."
        exit 1
        ;;
esac
