/*
(5pts) Escreva um programa que gere uma imagem colorida representada por uma matriz 3D de
inteiros de dimensão 4 x 4 x 3. A imagem possui 16 pixels (4x4) e cada pixel possui os valores dos canais
RGB (vermelho, verde e azul). O programa deve:
a) Gerar os valores dos canais R, G e B de cada pixel com números aleatórios no intervalo [0, 255].
(1.5pts)
b) Calcular e imprimir a média de intensidade de cada canal (R, G e B) separadamente. (1.5pts)
c) Calcular e imprimir o pixel mais brilhante da imagem, isto é, aquele cuja soma R+G+B é máxima,
bem como sua posição na matriz. (1pt)
d) Calcular e imprimir a imagem em escala de cinza, considerando que o valor de cada pixel em tons
de cinza é dado pela média aritmética de suas componentes R, G e B. (1pt)

Exemplo de execução:
**** Imagem colorida (4x4):
(224,181,134) (208,173, 22) ( 76, 12,148) (216,229,226)
(106,137,122) (107, 58, 23) ( 18, 31,235) (227, 88,141)
( 28, 23,159) ( 80, 83, 58) ( 35, 62, 87) ( 1,146,226)
(218,104,203) ( 45, 91, 2) (229,104, 75) (141,115,109)
**** Média dos canais:
R: 122.44
G: 102.31
B: 123.12
**** Pixel mais brilhante: posição (0,3), intensidade = 671
**** Imagem em escala de cinza:
179 134 78 223
121 62 94 152
70 73 61 124
175 46 136 121 */

#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#define MIN 0
#define MAX 255
#define CORES 3
#define DIMENSOESPIXEL 4
#define DIMENSOESIMAGEM 4


int main(){
    int pixel[DIMENSOESPIXEL][DIMENSOESPIXEL][CORES];
    int i=0; //variável iterativas
    int j=0; //variável iterativas
    int k=0; //variável iterativas
    float intensidadeR=0; // QUANDO K FOR == 0
    float intensidadeG=0; // QUANDO K FOR == 1
    float intensidadeB=0; //QUANDO K FOR == 2
    int maisBrilhante=0;  // é tipo uma flag
    int a=0; //marca onde está o pixel mais brilhante
    int b=0; //marca onde está o pixel mais brilhante
    int contadorDePixels=0; //isso vai fazer com que a imagem saia 4x4 (um quadrado) em vez de 16x1 (pixels enfileirados).
    int contadorDePixelsDaImagemEmTonsDeCinza=0; //isso vai fazer com que a imagem saia 4x4 (um quadrado) em vez de 16x1 (pixels enfileirados).



    srand(time(NULL));

    printf("Imagem colorida:\n\n");
        for(i=0; i<DIMENSOESPIXEL; i++){

            for(j=0; j<DIMENSOESPIXEL; j++){
            contadorDePixels++;
                for(k=0; k<CORES; k++){
                    pixel[i][j][k] = MIN + (rand() % (MAX - MIN + 1));

                    if (k == 0)                                                     // VENDO QUAL EH A INTENSIDADE DE CADA COR E ALOCANDO À MEMORIA
                    intensidadeR = intensidadeR + pixel[i][j][k];
                    else if (k==1)
                    intensidadeG = intensidadeG + pixel[i][j][k];
                    else
                    intensidadeB = intensidadeB + pixel[i][j][k];

                    }
               printf("(%d,%d,%d)\t", pixel[i][j][0],pixel[i][j][1],pixel[i][j][2]);
               if((contadorDePixels == 4 ||contadorDePixels == 8 ||contadorDePixels == 12)){
               printf("\n");
            }
        }
    }
    maisBrilhante = (pixel[0][0][0] + pixel[0][0][1] + pixel[0][0][2]);

        for(i=0; i<DIMENSOESPIXEL; i++){ //bora percorrer a matriz tridimensional com o fito de encontrar a maior soma R + G + B.

            for(j=0; j<DIMENSOESPIXEL; j++){

                for(k=0; k<CORES; k++){

                if((maisBrilhante) < (pixel[i][j][0]+ pixel[i][j][1] + pixel[i][j][2])) {
                maisBrilhante = (pixel[i][j][0] + pixel[i][j][1] + pixel[i][j][2]);
                a=i; //linha
                b=j; //coluna

                }
            }
        }
    }

    printf("\n\n\nImagem em escala de cinza:\n\n"); // bora criar agora uma imagem cujos pixels são a média aritmética simples de seus componentes R, G, e B?
        for(i=0; i<DIMENSOESPIXEL; i++){

            for(j=0; j<DIMENSOESPIXEL; j++){
                contadorDePixelsDaImagemEmTonsDeCinza++;
                for(k=0; k<CORES; k++){
                }

            printf("%d ", (((pixel[i][j][0] + pixel[i][j][1] + pixel[i][j][2]))/3));
            if((contadorDePixelsDaImagemEmTonsDeCinza == 4 ||contadorDePixelsDaImagemEmTonsDeCinza == 8 ||contadorDePixelsDaImagemEmTonsDeCinza == 12)) {
            printf("\n");
            }
           }
       }

         printf("\n\n\nRESULTADOS");
         printf("\n\nMedia de Intensidade R foi %f.", intensidadeR/16);
         printf("\nMedia de Intensidade G foi %f.", intensidadeG/16);
         printf("\nMedia de Intensidade B foi %f.\n", intensidadeB/16);
         printf("\n\nA maior intensidade foi %d,\n", maisBrilhante);
         printf("e ela se encontra na coordenada (%d,%d).\n", a+1, b+1); // porque não quero que os índices de linhas e colunas sejam zero.

return 0;
}
