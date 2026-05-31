#!/bin/bash

variable="globale"

fonction_test() {

    echo "Dans la fonction avant local : $variable"

    local variable="locale"

    echo "Dans la fonction après local : $variable"
}

echo "Avant appel : $variable"

fonction_test

echo "Après appel : $variable"
