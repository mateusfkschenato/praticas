/*
Este programa lê três valores inteiros e fornece a soma e o produto desses três números (cada um em uma linha) com mensagens explicando as saídas.
Entradas: três valores inteiros (lidos via teclado)
Saída: a soma dos três valores lidos na tela e o produto dos três valores lidos na tela.
*/

#include <stdio.h>

int main(void)
{
    int val1, val2, val3; //Declaração da variáveis de entrada: os números inteiros os quais serão posteriormente somados e multiplicados entre si.
    int soma; //Declaração da variável com o resultado da soma dos três números.
    int produto; //Declaração da variável com o resultado do produto dos três números.
    printf("Valor do primeiro termo da soma e do produto:\n");
    scanf("%d", &val1);

    printf("Valor do segundo termo da soma e do produto:\n");
    scanf("%d", &val2);

    printf("Valor do terceiro termo da soma do produto:\n");
    scanf("%d", &val3);


    soma = val1 + val2+ val3;
    produto = val1*val2*val3;


    printf("Resultado da soma: %d \n", soma);

    printf("Resultado do produto: %d", produto);
    return 0;
}
