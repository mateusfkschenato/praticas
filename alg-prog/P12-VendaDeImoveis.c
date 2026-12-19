#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAX 200 // maximo de registros.

typedef struct {
    int tipo; // código do cômodo (1..6)
    float area; // área em m²
} COMODO;

// cômodos:1=sala, 2=cozinha, 3=garagem, 4=banheiro, 5=dormitorio, 6=suite

typedef struct {
    int codigo;
    char endereco[50];
    float areaTotal;
    float valor;
    COMODO comodos[10]; // até 10 cômodos cadastrados
    int numComodos; // quantidade efetiva em 'comodos'
} IMOVEL;

// Prototype
void linha ();
void tabela ();
void funcao1 (char nomearquivo[]);
void funcao2 (char nomearquivo[]);
void funcao3(char nomearquivo[], char nomearquivoTexto[]);

// Design functions

void linha () {
    for (int i = 0; i < 45; i++) {
        printf("- ");
    }
    printf("\n");
}

void tabela () {
    printf("\n --- CONTEUDO DO ARQUIVO --- \n");
    printf("CODIGO\tENDERECO\t\t\t\t\t\tVALOR\tNCOMODOS\n");
    linha();
}
void funcao1 (char nomearquivo[]) {         // This function prints the current content of the .bin file.
    int i = 0;      // iteração
    int j = 0;      // iteração

    FILE *arq;
    arq = fopen(nomearquivo, "r+b");

    if (arq == NULL) {
        printf("Erro ao abrir o arquivo.\n");
    }

    else {
        IMOVEL vetorDeImoveis[MAX]; // vetor para armazenar os imóveis lidos do arquivo

        while (fread(&vetorDeImoveis[i], sizeof(IMOVEL), 1, arq)) {
            i++; // esse contador vai me dizer quantos imoveis foram lidos!
        }

        tabela();

        for (j = 0; j < i; j++) {
            printf("%d\t%-40s\t%.2f\t%d\n", vetorDeImoveis[j].codigo, vetorDeImoveis[j].endereco, vetorDeImoveis[j].valor, vetorDeImoveis[j].numComodos);
        }

        fclose(arq);



    }
}

void funcao2 (char nomearquivo[]) {         // This function gives user the opportunity to change an adreess (street). 
    FILE *arq;                              // If the user passes an existing code, it changes the .bin file 
    arq = fopen(nomearquivo, "r+b");        // Otherwise, it doesn't change anything.
    int codigoDigitado;
    int foiEncontrado = 0; // flag
    int i = 0;            // iteração
    int j = 0;           // iteração

    if (arq == NULL) {
        printf("Erro ao abrir o arquivo.\n");
    }

    else {
        IMOVEL vetorDeImoveis[MAX]; // vetor para armazenar os imóveis lidos do arquivo

        while (fread(&vetorDeImoveis[i], sizeof(IMOVEL), 1, arq)) {
            i++; // esse contador vai me dizer quantos imoveis foram lidos!
        }

        printf("\nQual codigo do imovel cujo endereco tu queres editar? ");
        scanf("%d", &codigoDigitado);
        getchar();

        // Busca pelo imóvel com o código digitado
        for (j = 0; (!foiEncontrado) && (j < i); j++) {
           if  (codigoDigitado == vetorDeImoveis[j].codigo) {
                foiEncontrado = 1; 

                printf("\n***IMOVEL ENCONTRADO***\n");

                printf("Codigo: %d\n", vetorDeImoveis[j].codigo);
                printf("Endereco atual: %s\n", vetorDeImoveis[j].endereco);
                printf("Valor: %.2f\n", vetorDeImoveis[j].valor);

                printf("Digite o novo endereco: ");
                fgets(vetorDeImoveis[j].endereco, 50, stdin);
                // Altera na memória:
                vetorDeImoveis[j].endereco[strcspn(vetorDeImoveis[j].endereco, "\n")] = '\0';

                // Altera no arquivo:
                fseek(arq, j * sizeof(IMOVEL), SEEK_SET); // posiciona o cursor no local correto
                fwrite(&vetorDeImoveis[j], sizeof(IMOVEL), 1, arq); // escreve a estrutura atualizada no arquivo

                 printf("Endereco atualizado com sucesso!\n");
           }
        }

        if (!foiEncontrado) {
            printf("Imovel com codigo %d nao encontrado.\n", codigoDigitado);
        }

        fclose(arq);


        }
    }

void funcao3(char nomearquivo[], char nomearquivoTexto[]) {     // This function exports the content present in the .bin file into
    FILE *arq;                                                  // a text file (whose name is given by the user).
    FILE *arqtexto;
    arq = fopen(nomearquivo, "rb");
    arqtexto = fopen(nomearquivoTexto, "w");    

    if (arq == NULL || arqtexto == NULL) {
        printf("Erro ao abrir um dos arquivos.\n");
    }

    else {
        IMOVEL imovel;

        while(fread(&imovel, sizeof(IMOVEL), 1, arq) == 1) { // A condição desse while é: estar lendo um imóvel do arquivo binário
            fprintf(arqtexto, "%d|%s|%f|%d\n", imovel.codigo, imovel.endereco, imovel.valor, imovel.numComodos);
        }

        printf("\nExportacao concluida!\n");


        fclose(arq);
        fclose(arqtexto);
    }
}

int main () {                                       // Main function
    char nomearquivo[100];
    char nomearquivoTexto[100];
    int i = 0;
    int j = 0;
    printf("Digite o nome do arquivo: ");
    fgets(nomearquivo, 100, stdin);
    nomearquivo[strcspn(nomearquivo, "\n")] = '\0'; // Substitui o \n por \0 a fim de evitar problemas

    funcao1(nomearquivo);
    funcao2(nomearquivo);
    funcao1(nomearquivo);
    funcao2(nomearquivo);
    funcao1(nomearquivo);
    funcao2(nomearquivo);

    printf("Informe o nome do arquivo texto a ser criado: ");
    fgets(nomearquivoTexto, 100, stdin);
    nomearquivoTexto[strcspn(nomearquivoTexto, "\n")] = '\0'; // Substitui o \n por \0 a fim de evitar problemas

    funcao3(nomearquivo, nomearquivoTexto);

    return 0;
}