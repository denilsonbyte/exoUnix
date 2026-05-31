#!/bin/bash

log_info() {

    local date_log
    date_log=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$date_log] [INFO] $1" >> app.log
}

log_warn() {

    local date_log
    date_log=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$date_log] [WARN] $1" >> app.log

    echo -e "\e[33m[WARN] $1\e[0m" >&2
}

log_erreur() {

    local date_log
    date_log=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$date_log] [ERREUR] $1" >> app.log

    echo -e "\e[31m[ERREUR] $1\e[0m" >&2
}
