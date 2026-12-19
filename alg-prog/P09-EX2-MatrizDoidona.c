/*

ANTES DE TUDO: No programa principal deve haver as três funcões. Uma deve ser acionada após a outra.

A) Fazer uma funcao void. ela recebe uma matriz de inteiros (mat), suas dimensoes, edois
numeros. Esses dois numeros vao ser o intervalo de numeros pseudoaleatorios que vao ser criado,
sendo eles o inicio e o fim, repsectivamente.

Use numeros pseudoalatorios, for dentro de for.

B) Basicamente imprimir o que a funcao A acabou de fazer.

C) Fazer uma funcao void. Ela recebe uma matriz (mat) e calcula o maior valor que  está nessa matriz.
Além disso, ela vai adicionar TODOS OS NÚMEROS da mat para um vetor (unidimensional)
QUE SÃO DIVISORES NATURAIS desse maior valor da matriz.
Ta tudo bem se houver numeros duplicados!

ATENTE-SE: no main, preciso imprimir esse maior valor e tambem o vetor gerado.

*PROCESSAMENTO DO PROGRAMA*
1. declara a matriz, que tem tamanho maximo 20x20. e o vetor dos divisores que tem tamanho maximo 400.
2. printf("indique as dimensoes m e n") e escaneie.
3. printf("Digite os valores fim e inicio);
4. chama a A (gera os elementos da mat)
5. chama a B (imprime mat)
6. chama a C. (gera o vet, com os numeros da mat que sao divisores do maior numero da mat)
7. imprime o vet, e o maior valor da mat.

FIM

*/
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#define NMAX 20

//FUNÇÃO QUE CRIA A MATRIZ
 void criaMat(int m, int n, int mat[m][n], int inicio, int fim){
    int i, j;
    srand(time(NULL));


    for (i = 0; i < m; i++){
        for (j = 0; j < n; j++){
             mat[i][j] = (inicio + (rand() % (fim - inicio + 1)));
        }
    }

 }
//FUNÇÃO QUE ACESSA A MATRIZ QUE FOI CRIADA E IMPRIME-A
 void imprimeMat(int m, int n, int mat[m][n]){
     int i, j;
     printf("Matriz: \n\n");
     for (i = 0; i < m; i++){
        for (j = 0; j < n; j++){
            printf("[%d]\t", mat[i][j]);
        }
        printf("\n");
     }
 }
//FUNÇÃO QUE CALCULA SOBRE A MATRIZ QUE FOI CRIADA
 void calculeiraMat(int m, int n, int mat[m][n], int vet[n*m], int *maiorValor, int *qtdVet){
     int i, j;
     *maiorValor = mat[0][0];

    //ACHA O MAIOR VALOR DA MATRIZ
     for (i = 0; i < m; i++){
        for (j = 0; j < n; j++){
                if (mat[i][j] > *maiorValor){
                    *maiorValor = mat[i][j];
                }
        }
     }

     *qtdVet = 0;
    //CRIA O VETOR COM OS DIVISORES DO MAIOR VALOR
     for (i = 0; i < m; i++){
        for (j = 0; j < n; j++){
            if (*maiorValor % mat[i][j] == 0){
                vet[*qtdVet] = mat[i][j];        //Isso permite que o vetor tenha o tamanho
                (*qtdVet)++;                    //de exatamente igual ao numero de elementos, evitando lixos de memória (que poderiam aparecer caso o vetor houvesse mais espaços não preenchidos)
            }
        }
     }
 }


 int main(){
    int mat[NMAX][NMAX];    // matriz em questão
    int vet[NMAX*NMAX];     // vetor cujo tamahho máximo é o produto do máximo de linhas e o máximo de colunas
    int m;                  // linhas
    int n;                  // colunas
    int k;                  // vetor
    int inicio;             // limite à esquerda do intervalo de geração dos números pseudoaleatórios
    int fim;                // limite à direita do intervalo de geração dos números pseudoaleatórios
    int maiorValor = 0;     // um valor que será diretamente modificado pela funcao void CalculeiraMat. Ao fim dela, terá um novo valor.
    int qtdVet = 0;         // um valor que será diretamente modificado pela funcao void CalculeiraMat. Ao fim dela, terá um novo valor.

    printf("Digite a quantidade m de linhas, entre 1 e 20: ");
    scanf("%d", &m);
    printf("Digite a quantidade n de colunas, entre 1 e 20: ");
    scanf("%d", &n);

    if ((m < (NMAX + 1)) && (n < (NMAX + 1))){

        printf("\nDigite o valor de inicio: ");
        scanf("%d", &inicio);
        printf("Digite o valor de fim, sendo esse valor maior que o de inicio: ");
        scanf("%d", &fim);
        printf("\n");

        if (inicio <= fim){

            criaMat(m, n, mat, inicio, fim);                        // a)

            imprimeMat(m, n, mat);                                  // b)

            calculeiraMat(m, n, mat, vet, &maiorValor, &qtdVet);    // c)

            printf("\nMaior valor da matriz: %d", maiorValor);
            printf("\n\nVetor com numeros da matriz que sao divisores do maior valor: [ ");

            for (k = 0; k < qtdVet; k++) {
                printf("%d ", vet[k]);
            }

            printf("]\n");
    }

        else
            printf("O valor de inicio deve ser menor ou igual que o valor de fim.\n");
    }
    else
        printf("\nExcedeste o limite de linhas ou colunas.\n");
 return 0;
 }
