/*
Por Mateus Schenato em 13 de março de 2026.

Neste programa, o usuário fornece três dados de entrada: o volume inicial do tanque, o volume desejado de água em seu tanque a taxa de enchimento do tanque em litros (L) por minuto.

Entrada: v0 do tanque, isto é, o volume incial; vf do tanque, isto é, o volume final e desejado de água no tanque; i, isto é, a taxa de enchimento do tanque em litros (L) por minuto.

Saída: t, isto é, o tempo mínimo de minutos necessário para obter vf. Esse valor deve ser um número inteiro.
*/

#include <stdio.h>
#include <math.h>

int main (void)
{
    int v0; //Declaracao da variavel de entrada que representa o volume inicial de agua no tanque
    int vf; //Declaracao da variavel de entrada que representa o volume final e esperado de agua para o tanque
    int i; //Declaracao da variavel de entrada que representa o a taxa de enchimento do tanque em litros por minuto
    int t; //Declaracao da variavel de saida que representa oc tempo, em minutos, necessario para o tanque ser enchido

    printf("Qual o volume incial de agua no tanque? ");
    scanf("%d", &v0);

    printf("Qual o volume esperado de agua no tanque? ");
    scanf("%d", &vf);

    printf("Qual a taxa de enchimento de agua no tanque em litros a cada minuto? ");
    scanf("%d", &i);

    t = ceil((vf - v0) / (float)i);

    printf("O tempo necessario para o tanque ser enchido eh: %d minutos", t);
    return 0;

}
