#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage : $0 fichier"
    exit 1
fi

fichier="$1"

case "${fichier,,}" in
    *.jpg|*.jpeg|*.png|*.gif)
        echo "image"
        ;;
    *.mp3|*.wav|*.ogg)
        echo "audio"
        ;;
    *.mp4|*.avi|*.mkv)
        echo "video"
        ;;
    *.txt|*.md|*.csv)
        echo "texte"
        ;;
    *.sh|*.py|*.c)
        echo "code"
        ;;
    *)
        echo "inconnu"
        ;;
esac
