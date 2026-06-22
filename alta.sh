#!/bin/bash

archivo="alumnos.txt"

# Crear archivo si existe
if [ ! -f $archivo ]; then
        touch &archivo
fi

# --------- ALTA (segura) ---------
echo "=== ALTA DE ALUMNO ==="
read -p "ID: " id

# Validar duplicado
if grep -q "^$id|" $archivo; then
	echo "Error: ID ya existe"
	return
fi

read -p "Nombre: " nombre
read -p "Edad: " edad

echo "$id|$nombre|$edad" >> $archivo
echo "Alumno agregado"
