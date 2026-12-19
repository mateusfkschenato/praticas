/* OS TERMOS DESSA SERIE SAO FRAÇÕES COM 1 NO NUMERADOR E UMA VARIÁVEL DENOMINADOR NO DENOMINADOR.
ESSA VARIÁVEL AUMENTA EM UMA UNIDADE CONFORME A SOMA DA SERIE S TENTA SE APROXIMAR DO VALOR INFORMADO PELO USUARIO
A SOMA DESSA SERIE S FUNCIONA DA SEGUINTE MANEIRA: SE O DENOMINADOR DA FRAÇÃO É UM NÚMERO ÍMPAR, A FRAÇÃO É POSITIVA; SE O DENOMINADOR DA FRAÇÃO É UM NÚMERO PAR, A FRAÇÃO É NEGATIVA
O PROGRAMA DEVE INFORMAR A SOMA DA SERIE S ATÉ QUE O PRÓXIMO TERMO DA SÉRIE SEJA MENOR QUE O VALOR INFORMADO. DEPOIS, INFORMAR O ÚLTIMO DENOMINADOR QUE FOI UTILIZADO; POR FIM, INFROMAR QUAL FOI O ÚLTIMO TERMO
*/

#include <stdio.h>
#include <math.h>

int main ( ) {
    float valorInformado;
    float termo;
    int denominador = 1;
    float somaTermos =0;

    printf("Qual valor? ", valorInformado);
    scanf("%f",&valorInformado);

    do {
        termo = 1 / (float)denominador;

        printf("O termo %d eh %f.\n", denominador, termo);

        denominador = denominador + 1;

        if(denominador%2==0)
            somaTermos = somaTermos + termo;
        else
            somaTermos = somaTermos - termo;

    } while (termo > valorInformado);

        termo = 1 / (float)denominador;

        printf("O termo %d eh %f.\n", denominador, termo);

        denominador = denominador - 1;

    printf("\nA soma dos termos utilizados ate o proximo termo da serie ser menor que o valor informado foi %f.\n", somaTermos);
    printf("\nO denominador do ultimo termo da serie foi %d.\n", denominador);
    printf("\nO termo seguinte dessa serie seria %f.\n", termo);

    return 0;


}

