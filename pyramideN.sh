#!/bin/bash

read -p "Entrez la hauteur de la pyramide : " N

for ((i=1; i<=N; i++))
do
    # Espaces
    for ((j=i; j<N; j++))
    do
        echo -n " "
    done

    # Étoiles
    for ((k=1; k<=2*i-1; k++))
    do
        echo -n "*"
    done

    echo
done

