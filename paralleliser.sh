#!/bin/bash

declare -a pids

reussites=0
echecs=0

if [ $# -eq 1 ] && [ -f "$1" ]; then

    while read -r commande
    do
        bash -c "$commande" &
        pids+=($!)
    done < "$1"

else

    for commande in "$@"
    do
        bash -c "$commande" &
        pids+=($!)
    done

fi

for pid in "${pids[@]}"
do
    wait "$pid"

    if [ $? -eq 0 ]; then
        ((reussites++))
    else
        ((echecs++))
    fi
done

echo "-------------------"
echo "Succès : $reussites"
echo "Échecs : $echecs"o




