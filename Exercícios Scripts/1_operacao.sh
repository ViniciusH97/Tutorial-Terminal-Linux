#!/bin/bash
# Calculadora simples com números inteiros e validação de entrada.
# Validar antes da aritmética é importante: entrada não validada dentro de
# $(( )) pode ser interpretada como expressão, não apenas como número.

eh_inteiro() {
    [[ "$1" =~ ^-?[0-9]+$ ]]
}

echo "Escolha uma operação:"
echo -e "1)Soma\n2)Subtração\n3)Multiplicação\n4)Divisão"
read -r escolha

case "$escolha" in
    1|2|3|4) ;;
    *)
        echo "Erro: operação inválida. Escolha um número de 1 a 4." >&2
        exit 1
        ;;
esac

echo "Operação escolhida: $escolha"
echo "Digite o primeiro número:"
read -r num1
echo "Digite o segundo número:"
read -r num2

if ! eh_inteiro "$num1" || ! eh_inteiro "$num2"; then
    echo "Erro: digite apenas números inteiros." >&2
    exit 1
fi

# 10# força leitura decimal, para "08" não ser tratado como octal inválido.
# O sinal é tratado à parte porque 10#-8 não é sintaxe válida.
para_decimal() {
    case "$1" in
        -*) echo $(( -10#${1#-} )) ;;
        *)  echo $(( 10#$1 )) ;;
    esac
}
num1=$(para_decimal "$num1")
num2=$(para_decimal "$num2")

case "$escolha" in
    1) echo "Resultado: $num1 + $num2 = $((num1 + num2))" ;;
    2) echo "Resultado: $num1 - $num2 = $((num1 - num2))" ;;
    3) echo "Resultado: $num1 x $num2 = $((num1 * num2))" ;;
    4)
        if [ "$num2" -eq 0 ]; then
            echo "Não é possível realizar divisão por zero" >&2
            exit 1
        fi
        echo "Resultado: $num1 / $num2 = $((num1 / num2)) (divisão inteira)"
        ;;
esac
