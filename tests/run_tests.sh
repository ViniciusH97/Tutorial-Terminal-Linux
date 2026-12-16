#!/bin/bash
# Testes dos exercícios e dos exemplos de fundamentos.
# Uso: bash tests/run_tests.sh
set -u

RAIZ=$(cd "$(dirname "$0")/.." && pwd)
EXERCICIOS="$RAIZ/Exercícios Scripts"
FUNDAMENTOS="$RAIZ/2 - Fundamentos Script"
falhas=0

verificar() { # verificar <descricao> <saida> <trecho esperado>
    if [[ "$2" == *"$3"* ]]; then
        echo "ok - $1"
    else
        echo "FALHOU - $1: esperado conter '$3', obtido: $2"
        falhas=$((falhas + 1))
    fi
}

verificar_erro() { # verificar_erro <descricao> <comando...>
    local descricao="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        echo "FALHOU - $descricao: deveria sair com erro"
        falhas=$((falhas + 1))
    else
        echo "ok - $descricao"
    fi
}

# Exercício 1: calculadora
saida=$(printf '1\n10\n5\n' | bash "$EXERCICIOS/1_operacao.sh")
verificar "calculadora soma" "$saida" "Resultado: 10 + 5 = 15"
saida=$(printf '4\n7\n2\n' | bash "$EXERCICIOS/1_operacao.sh")
verificar "calculadora divisão inteira" "$saida" "Resultado: 7 / 2 = 3"
verificar_erro "calculadora divisão por zero" bash -c "printf '4\n7\n0\n' | bash '$EXERCICIOS/1_operacao.sh'"
verificar_erro "calculadora operação inválida" bash -c "printf '9\n' | bash '$EXERCICIOS/1_operacao.sh'"
verificar_erro "calculadora número inválido" bash -c "printf '1\nabc\n5\n' | bash '$EXERCICIOS/1_operacao.sh'"

# Exercício 2: palíndromo
saida=$(printf 'Radar\n' | bash "$EXERCICIOS/2_palindromo.sh")
verificar "palíndromo positivo" "$saida" "é um palíndromo"
saida=$(printf 'casa\n' | bash "$EXERCICIOS/2_palindromo.sh")
verificar "palíndromo negativo" "$saida" "NÃO é um palíndromo"

# Exercício 3: contador (não conta a pasta raiz; nome com quebra de linha)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/sub"
touch "$tmp/a.txt" "$tmp/sub/b.txt" "$tmp/com
quebra.txt"
saida=$(bash "$EXERCICIOS/3_Contador_de_arquivos.sh" "$tmp")
verificar "contador arquivos" "$saida" "Arquivos: 3"
verificar "contador diretórios" "$saida" "Diretórios: 1"
verificar_erro "contador caminho inválido" bash "$EXERCICIOS/3_Contador_de_arquivos.sh" "$tmp/nao-existe"

# Exercício 4: gerador de senha
saida=$(bash "$EXERCICIOS/4_gerador_de_senha.sh" 16)
senha="${saida#Senha gerada: }"
if [ "${#senha}" -eq 16 ] && [[ "$senha" =~ [A-Z] && "$senha" =~ [a-z] && "$senha" =~ [0-9] && "$senha" =~ [^A-Za-z0-9] ]]; then
    echo "ok - gerador de senha (16 caracteres, 4 classes)"
else
    echo "FALHOU - gerador de senha: '$senha'"
    falhas=$((falhas + 1))
fi
verificar_erro "gerador comprimento inválido" bash "$EXERCICIOS/4_gerador_de_senha.sh" 4

# Fundamentos: repetição e condicionais
saida=$(bash "$FUNDAMENTOS/estruturas_de_repetição.sh")
verificar "estruturas de repetição" "$saida" "Número: 10"
saida=$(printf '20\n10\n' | bash "$FUNDAMENTOS/estruturas condicionais.sh")
verificar "estruturas condicionais" "$saida" "O 20 é maior que 10"
verificar_erro "condicionais entrada inválida" bash -c "printf 'a\nb\n' | bash '$FUNDAMENTOS/estruturas condicionais.sh'"
saida=$(bash "$FUNDAMENTOS/variáveis_nao_modificáveis.sh")
verificar "variável readonly" "$saida" "Não foi possível modificar"

if [ "$falhas" -ne 0 ]; then
    echo "$falhas teste(s) falharam."
    exit 1
fi
echo "Todos os testes passaram."
