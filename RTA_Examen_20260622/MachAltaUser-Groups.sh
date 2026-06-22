#!/bin/bash

USUARIO_REF=$1
ARCHIVO=$2

PASS=$(sudo grep "^$USUARIO_REF:" /etc/shadow | cut -d: -f2)


while IFS=',' read -r nombre grupo home; do
   
    [[ "$nombre" =~ ^#.*$ || -z "$nombre" ]] && continue

   
    if ! getent group "$grupo" > /dev/null 2>&1; then
        sudo groupadd "$grupo"
        echo "Grupo $grupo creado"
    fi

   
    if ! getent passwd "$nombre" > /dev/null 2>&1; then
        sudo useradd -m -d "$home" -g "$grupo" "$nombre"
        
        sudo usermod -p "$PASS" "$nombre"
        echo "Usuario $nombre creado"
    fi

done < "$ARCHIVO"
