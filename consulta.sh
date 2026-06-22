#!/bin/bash

archivo="alumnos.txt"

# Crear archivo si existe
if [ ! -f $archivo ]; then
        touch &archivo
fi

# --------- CONSULTA ---------
echo "=== CONSULTA ==="
echo "1. Ver todos"
echo "2. Buscar por ID"
read -p "Opcion: " op

if [ "$op" == "1" ]; then
	cat $archivo
elif [ "$op" == "2" ]; then
	read -p "ID: " id
	grep "^$id|" $archivo
else
	echo "Opcion invalida"
fi
