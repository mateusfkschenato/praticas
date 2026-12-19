/*
POR MATEUS SCHENATO EM 17 DE ABRIL DE 2026.
ENUNCIADO:

Escreva um programa que leia os elementos de uma matriz quadrada M de dimensão N x N,
considerando N = 3. O programa deve:
a) Solicitar ao usuário os elementos da matriz, informando as posições no formato (linha, coluna),
iniciando em (1,1). (1pt)
b) Contar a quantidade de elementos iguais a zero percorrendo toda a matriz. (1.5pts)
c) Determinar se a matriz é esparsa, considerando que uma matriz é esparsa quando 70% ou mais
de seus elementos são iguais a zero. (1pt)
d) Calcular e imprimir a porcentagem de elementos significativos (valores diferentes de zero).
(1.5pts)
Exemplo de execução:
Digite o elemento da posição (1,1): 0
Digite o elemento da posição (1,2): 1
Digite o elemento da posição (1,3): 0
Digite o elemento da posição (2,1): 0
Digite o elemento da posição (2,2): 0
Digite o elemento da posição (2,3): 0
Digite o elemento da posição (3,1): 0
Digite o elemento da posição (3,2): 0
Digite o elemento da posição (3,3): 4
**** A matriz é esparsa.
**** Porcentagem de elementos significativos: 22.22%

*/

#include <stdio.h>
#include <math.h>
#define N 3
#define FALSE 0
#define TRUE 1
int main () {
    int matriz[N][N];
    int zeros =0;
    int esparsa = FALSE; // flag que indica se eh esparsa ou nao, comecça como sendo falsa
    float valorSignificativo =0;
    int i=0;
    int j=0;
    float percentual=0;

    for(i=0; i<N; i++){
        for(j=0; j<N; j++) {
            printf("\nDigite o elemento da coordenada (%d,%d):", i+1,j+1);
            scanf(" %d", &matriz[i][j]);
            if (matriz[i][j] == 0)
                zeros = zeros +1;
            if(matriz[i][j] !=0)
            valorSignificativo++;

        }

    }
    if ((((zeros /N*N) * 100) >= 0.70))
        esparsa = 1;

    printf("\n%d zeros.", zeros);

    if(esparsa == 1)
        printf("\nA matriz eh esparsa.\n");
    else
        printf("\nA matriz nao eh esparsa.\n");

    percentual = (valorSignificativo) / (N*N) * 100;
    printf("%f eh o percentual de elementos significativos.", percentual);

return 0;
}
