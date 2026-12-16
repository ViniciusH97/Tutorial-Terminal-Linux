#!/bin/bash
# Verificador de palíndromos: ignora espaços e diferença de maiúsculas.

read -r -p "Digite uma palavra: " palavra

# Remove espaços e converte para minúsculas.
palavra=$(printf '%s' "$palavra" | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')

if [ -z "$palavra" ]; then
    echo "Erro: digite uma palavra ou frase." >&2
    exit 1
fi

invertida=$(printf '%s' "$palavra" | rev)

if [ "$palavra" = "$invertida" ]; then
    echo "A palavra \"$palavra\" é um palíndromo!"
else
    echo "A palavra \"$palavra\" NÃO é um palíndromo!"
fi

# tr  - transforma caracteres; com -d, remove os caracteres indicados.
# rev - inverte a ordem dos caracteres da string.
