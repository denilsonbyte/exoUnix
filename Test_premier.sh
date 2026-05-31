#!/bin/bash

# Fonction qui teste si un nombre est premier
est_premier() {

    local n=$1

    if (( n < 2 )); then
        return 1
    fi

    for ((i=2; i*i<=n; i++))
    do
        if (( n % i == 0 )); then
            return 1
        fi
    done

    return 0
}

echo "Nombres premiers inférieurs à 100 :"

for ((n=2; n<100; n++))
do
    if est_premier "$n"; then
        echo "$n"
    fi
done
