#include <stdio.h>
#define N 3
#define TAMLINHA 1

typedef struct prod {
    int cod;                    // codigo do produto
    int qte;                    // quantidade disponivel em estoque
    float preco;                // preco de uma unidade do produto
} Produto;

Produto leProduto (Produto *prod);              // Prototype
void linha();                                   // Prototype
void mostraProduto (Produto vetorDeProdutos[]);  // Prototype


Produto leProduto (Produto *prod) {      // RECEBE O PARAMETRO POR REFERENCIA PQ VAI MUDAR ELE

    printf("\nCodigo do produto:");
    scanf("%d", &(prod->cod));

    printf("Quantidade disponivel em estoque:");
    scanf("%d", &(prod->qte));

    printf("Preco do produto:");
    scanf("%f", &(prod->preco));

    return *prod;
}


void linha (){
    int i;                  // Variável iterativa
    for ( i = 0; i < TAMLINHA; i++){
        printf("- ");
    }
    printf("\n");
}

void mostraProduto (Produto vetorDeProdutos[]) {  // RECEBE O PARAMETRO POR COPIA PQ NAO MUDA ELE
    int i; // Variável iterativa
    
    for (i = 0; i < N; i++){
        printf("|\t%d\t|\t%d\t|\tR$ %.2f\t|\n", vetorDeProdutos[i].cod, vetorDeProdutos[i].qte, vetorDeProdutos[i].preco);
    }


}

void mostraProdutoV2 (Produto vetorDeProdutos[], float estoques[]) { 
    int i; // Variável iterativa
    
    for (i = 0; i < N; i++){
        printf("|\t%d\t|\t%d\t|\t\tR$ %.2f\t| R$ %.2f\t\t|\n", vetorDeProdutos[i].cod, vetorDeProdutos[i].qte, vetorDeProdutos[i].preco, estoques[i]);
    }
}

/*
float totalGeralEstoque (Produto vetorDeProdutos[]){
    int i;
    float cont;
    for (i = 0; i < N; i ++){
        cont = cont + ((float)(vetorDeProdutos[i].qte) * vetorDeProdutos[i].preco);
    }

    return cont;
}

*/



int main (){
    Produto prod;
    Produto vetorDeProdutos[N];  
    int i;                          // Variável iterativa
    float totalGeralEstoque = 0; // acumuladora
    float estoques[N];

    for ( i = 0; i < N; i ++){
        printf("Prod %d", i+1);
        vetorDeProdutos[i] = leProduto(&prod);
    }

    printf("\nRELATORIO DOS PRODUTOS CADASTRADOS: \n");

    linha();

    printf("|\tCodigo\t|\tQuantidade\t|\tPreco\t|\n");

    linha ();

    mostraProduto(vetorDeProdutos);

    linha();

        // FIM DA PRIMEIRA AREA DO EXERCICIO!


    FILE *arquivo;

    float resultado;

    /* -------- ESCREVER -------- */

    arquivo = fopen("produtos.bin", "wb");

    if (arquivo == NULL) {
        printf("Erro ao abrir arquivo\n");
        return 1;
    }

    fwrite(vetorDeProdutos, sizeof(vetorDeProdutos), N, arquivo);

    fclose(arquivo);


    /* -------- LER -------- */

    arquivo = fopen("produtos.bin", "rb");

    if (arquivo == NULL) {
        printf("Erro ao abrir arquivo\n");
        return 1;
    }

    else {

    for (int k = 0; k < N; k++){
        fread(&vetorDeProdutos[k], sizeof(Produto), 1, arquivo);

        totalGeralEstoque = vetorDeProdutos[k].preco * vetorDeProdutos[k].qte + totalGeralEstoque;

        estoques[k] = vetorDeProdutos[k].preco * vetorDeProdutos[k].qte;
    }

}
    
    

    fclose(arquivo);

    /* -------- MOSTRAR -------- */


    printf("\n [NEW] RELATORIO DOS PRODUTOS CADASTRADOS: \n");

    linha();

    printf("|\tCodigo\t|\tQuantidade\t|\tPreco\t|\tTotal Estoque\t|\n");

    linha ();

    mostraProdutoV2(vetorDeProdutos, estoques);

    linha();

    printf("O valor total geral do estoque eh ");
    printf("R$ %.2f.", totalGeralEstoque);

    printf("\n\n");


   

    return 0;

}