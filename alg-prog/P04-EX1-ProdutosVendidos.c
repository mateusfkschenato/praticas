#include <stdio.h>
#include <math.h>

#define DIAS 7

int main () {
    int i;
    int produtosNoDia;
    int totalProdutos = 0;
    float mediaProdutos = 0;
    int diaMaisDeVinteProdutos = 0;
    int diaZeroProdutos = 0;
    int diaComMaisProdutosVendidos = 0;



    for (i = 1; i <= DIAS; i++ ) { //analisa o que eh necessario ate os sete dias
        printf("Quantos produtos foram vendidos no dia %d? ", i);
        scanf("%d", &produtosNoDia);

        totalProdutos = totalProdutos + produtosNoDia;

        mediaProdutos = totalProdutos / 7;

        if (produtosNoDia > diaComMaisProdutosVendidos) {
            diaComMaisProdutosVendidos = produtosNoDia;
        }



        if (produtosNoDia == 0) {
            diaZeroProdutos = diaZeroProdutos + 1;
        }
        if (produtosNoDia >= 20) {
            diaMaisDeVinteProdutos = diaMaisDeVinteProdutos + 1;
        }
    }

        printf("RESULTADOS SEMANAIS\n");
        printf("Total de produtos vendidos: %d\n", totalProdutos);
        printf("Media de produtos vendidos por dia: %f\n", mediaProdutos);
        printf("Dias com vendas acima de vinte produtos: %d\n", diaMaisDeVinteProdutos);
        printf("O maior numero de vendas em um mesmo dia foi: %d\n", diaComMaisProdutosVendidos);
        if (diaZeroProdutos == 0)
            printf("Nao houve dias em que nenhum produto foi vendido.");
        else
            printf("O número de dias em que nenhum produto foi vendido foi %d\n", diaZeroProdutos);




    return 0;
}



