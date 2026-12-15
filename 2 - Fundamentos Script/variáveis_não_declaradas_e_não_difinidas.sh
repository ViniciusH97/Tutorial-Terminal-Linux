#!/bin/bash

# Variável não declarada: sem "set -u", o Bash expande para string vazia.
# A forma ${variavel:-padrao} deixa isso explícito e evita erro com set -u.
echo "A variável não declarada: '${nao_declarada:-}'"

# Variável definida e depois removida com unset.
idade=20
echo "idade: $idade"
unset idade
echo "A variável idade foi removida: '${idade:-}'"
