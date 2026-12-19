#include <stdio.h>
#include <math.h>

#define N 5

float maiorDistancia(float vetX[], float vetY[], int tamanho, int *index1, int *index2);        // protótipo.

float maiorDistancia(float vetX[], float vetY[], int tamanho, int *index1, int *index2) {       // processamento da funcao.
    int i, j, k;
    float maior;
    
    maior = sqrt(pow((vetX[0]-vetX[0]), 2) + pow((vetY[0]-vetY[0]), 2));
    
    // procura o menor e guarda os seus indices. para isso, usam-se ponteiros.
    
    for (i = 0; i < tamanho; i++){
        for (j = 0; j < tamanho; j++){

        if ( (sqrt(pow((vetX[i]-vetX[j]),2))  +  (pow((vetY[i]-vetY[j]), 2))  ) > maior ) {
            
            maior = sqrt(pow((vetX[i]-vetX[j]), 2) + pow((vetY[i]-vetY[j]), 2));
            *index1 = i;
            *index2 = j;
        }
        }
    }
    
return maior;               
}

int main (){

    int i;
    int index1, index2 = 0;
    int tamanho;
    float vetX[N], vetY[N];
    float resultado;

    for (i = 0; i < N; i++){                                                    // comeca a perguntar
            printf("\nInforme as coordenadas x e y do ponto %d:", i+1);
            scanf("%f", &vetX[i]);
            scanf("%f", &vetY[i]);
    }

    tamanho = N;

    // voce pode acessar os valores dos indices pq são ponteiros. ou seja, o que alterou na funcao, eu consigo acessar aqui no main

    resultado = maiorDistancia(vetX, vetY, tamanho, &index1, &index2);
    printf("\nOs pontos (%.2f, %.2f) e (%.2f, %.2f) tem a maior distancia: %f", vetX[index1], vetY[index1], vetX[index2], vetY[index2], resultado);


return 0;
}
