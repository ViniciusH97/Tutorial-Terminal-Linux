#!/bin/bash
# Conta arquivos e diretórios dentro de um diretório, sem contar a própria
# pasta informada. Aceita o caminho como argumento ou pergunta ao usuário.
# Uso: ./3_Contador_de_arquivos.sh [diretório]

caminho="${1:-}"
if [ -z "$caminho" ]; then
    read -r -p "Digite o caminho do diretório: " caminho
fi

if [ ! -d "$caminho" ]; then
    echo "Erro: O caminho informado não é um diretório válido." >&2
    exit 1
fi

# -mindepth 1 exclui a pasta raiz da contagem. Contar com -printf '.' evita
# erro com nomes de arquivo que contêm quebra de linha (wc -l contaria errado).
arquivos=$(find "$caminho" -mindepth 1 -type f -printf '.' | wc -c)
diretorios=$(find "$caminho" -mindepth 1 -type d -printf '.' | wc -c)
arquivos=${arquivos//[[:space:]]/}
diretorios=${diretorios//[[:space:]]/}

echo "Arquivos: $arquivos"
echo "Diretórios: $diretorios"
