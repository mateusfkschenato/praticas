/*
Por Mateus Schenato em 13 de março de 2026.

Este programa lê um número fornecido pelo usuário. Se o numero for maior ou igual azero, calcula e mostra a sua raiz quadrada. Se o numero for menor que zero, mostra uma mensagem dizendo que o número é inválido.

Entrada: um número real positivo (lido via teclado).

Saída: a raiz quadrada do número escrito pelo usuário, como sendo um valor real positivo.
*/

#include <stdio.h>
#include <math.h>
#define NUM 3

int main (void)
{
    int i=0;
    int j=0;
    int k=0;
    int cont=0;
    float x; //Declaração da variável de entrada que representa o numero real positivo do qual sua raiz quadrada será extraída
    float y; //Declaracao da variavel de saida que representa o resultado da raiz quadrada do valor representado perla variavel de entrada

    for(i=0; i<NUM; i++){

    printf("Escreva um numero real positivo: ");
    scanf("%f", &x);


    if (x < 0) {
        printf ("Seu panaca! Voce esta inserindo um numero negativo, o que eh proibido! Insira outro numero.\n\n");

    }
    if (x>= 0){
        y = sqrt (x);
        printf("A raiz quadrada do numero que voce inseriu eh: %f.\n\n",y);
    }

    if(x==3) {
        printf("Seu banana nanica!\n\n");
    }
    }
    scanf("%d", &i);
    printf("\n");

    for (j=i; j>0;j--) {

            for(k=0; k<j; k++){
                printf("#");
            }
            printf("\n");
    }






    return 0;
}

