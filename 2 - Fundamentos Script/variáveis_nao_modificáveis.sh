#!/bin/bash

# Tornando variáveis não modificáveis com readonly.
# Depois de declarada, qualquer tentativa de atribuir outro valor gera erro.

readonly nome="Lucas"
echo "nome: $nome"

# A tentativa roda em um subshell (parênteses) para mostrar o erro sem
# encerrar o script principal.
if ( nome="Outro" ) 2>/dev/null; then
    echo "A variável foi modificada (não era para acontecer)."
else
    echo "Não foi possível modificar a variável readonly."
fi

echo "Olá, $nome!"
