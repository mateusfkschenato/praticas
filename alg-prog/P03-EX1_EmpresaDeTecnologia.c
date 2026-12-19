/* POR MATEUS SCHENATO EM 20 DE MARCO DE 2026
ESTE PROGRAMA VERIFICA SE UM CANDIDATO PODE SER APROVADO EM UMA EMPRESA DE TECNOLOGIA. PARA ISSO, ELE PRECISA ATENDER A TRÊS CRITÉRIOS.
CRITERIO UM: NOTA MAIOR QUE 70 PONTOS NA PROVA DE LÓGICA;
CRITERIO DOIS: NOTA MAIOR QUE 60 PONTOS NA PROVA DE INGLÊS TÉCNICO;
CRITERIO TRÊS: NOTA MAIOR QUE 50 PONTOS NA ENTREVISTA OU NOTA MAIOR QUE 90 PONTOS NA PROVA DE REDAÇÃO.

OS DADOS DE ENTRADA DESTE PROGRAMA SÃO AS NOTAS DE: LÓGICA, INGLÊS, ENTREVISTA E REDAÇÃO.
O DADO DE SAÍDA DESTE PROGRAMA É A MENSAGEM DE CONTRATADO OU NÃO CONTRATADO

O OBJETIVO DESSE PROGRAMA É VERIFICAR SE, DADO NOTAS EM QUATRO INSTRUMENTOS AVALIATIVOS, UM CANDIDATO PODE SER CONTRATADO EM UMA EMPRESA DE TECNOLOGIA.
*/

#include <stdio.h>

int main () {
int logica, ingles, entrevista, redacao;

printf("Qual nota você tirou em lógica? ");
scanf("%d", &logica);

printf("Qual nota você tirou em inglês? ");
scanf("%d", &ingles);

printf("Qual nota você tirou na entrevista? ");
scanf("%d", &entrevista);

printf("Qual nota você tirou na redação? ");
scanf("%d", &redacao);

if ((logica > 70 && logica < 101) && (ingles > 60 && ingles < 101) && ((entrevista > 50 && entrevista < 101) || (redacao > 90 && redacao < 101)))
    printf("UHUUUUUU! Candidato aprovado: você tá dentro.");

else
    printf("Candidato reprovado: infelizmente você não será contratado nesta empresa.");

    return 0;

}





