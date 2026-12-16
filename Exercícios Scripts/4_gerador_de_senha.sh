#!/bin/bash
# Gerador de senha aleatória usando a fonte de aleatoriedade do sistema
# (/dev/urandom). Para senhas reais, prefira um gerenciador de senhas.
# Uso: ./4_gerador_de_senha.sh [comprimento]

comprimento="${1:-}"
if [ -z "$comprimento" ]; then
    read -r -p "Digite o tamanho da senha: " comprimento
fi

if ! [[ "$comprimento" =~ ^[0-9]+$ ]] || [ "$comprimento" -lt 8 ] || [ "$comprimento" -gt 128 ]; then
    echo "Erro: informe um comprimento entre 8 e 128." >&2
    exit 1
fi

caracteres='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()_=+-'

# Gera até a senha conter maiúscula, minúscula, número e símbolo.
while true; do
    senha=$(LC_ALL=C tr -dc "$caracteres" < /dev/urandom | head -c "$comprimento")
    if [[ "$senha" =~ [A-Z] && "$senha" =~ [a-z] && "$senha" =~ [0-9] && "$senha" =~ [^A-Za-z0-9] ]]; then
        break
    fi
done

echo "Senha gerada: $senha"
