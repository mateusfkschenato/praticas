#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define MIN 0
#define MAX 2

/* 
Bora quebrar esse problemão em quatro menorzinhos?

1. leitura de dados de entrada do usúario referentes ao tamanho da sala;
2. gravar dados na matriz e imprimi-los;
3. leitura de dados de entrada do usuário referentes ao que ele quer mudar;
4. alterar as mudanças, no .txt.

*/

int main() {
    // Declaração de variáveis
    int fileiras, poltronas;
    int matriz[10][10];
    int alt_fileira, alt_poltrona, novo_valor;

    // Variáveis para ler o cabeçalho do txt e controlar os contadores
    int f_arq, p_arq;
    int ch;
    int cont_f = 1; // Contador de fileiras
    int cont_p = 1; // Contador de poltronas
    srand(time(NULL));

    // Usarei return 1 em caso de erros para evitar uma caçambada de if's e else's 

    // PARTE 1
    printf("Informe o numero de fileiras (1 a 10): ");
    scanf("%d", &fileiras);
    if (fileiras < 1 || fileiras > 10) {
        printf("Quantidade inválida de fileiras!\n");
        return 1;
    }

    printf("Informe o numero de poltronas por fileira (1 a 10): ");
    scanf("%d", &poltronas);
    if (poltronas < 1 || poltronas > 10) {
        printf("Quantidade inválida de poltronas!\n");
        return 1;
    }

    // PARTE 2
    FILE *arq = fopen("cinema.txt", "w");
    if (arq == NULL) {
        printf("Erro ao abrir o arquivo para escrita.\n");
        return 1;
    }

    // Grava o cabeçalho: dimensões da sala de cinema
    fprintf(arq, "%d %d\n", fileiras, poltronas);

    printf("\nMatriz gerada:\n");

    // Esse for dentro de for preenche a matriz e imprime-a corretamente tanto na tela como no arquivo texto
    for (int i = 0; i < fileiras; i++) {
        for (int j = 0; j < poltronas; j++) {
            matriz[i][j] = ((rand() % (MAX - MIN + 1)) + MIN); 
            
            // Na tela
            printf("%d\t", matriz[i][j]);
            
            // Em cinema.txt
            fprintf(arq, "%d ", matriz[i][j]);
        }

        printf("\n");
        fprintf(arq, "\n");
    }

    fclose(arq);

    // PARTE 3
    printf("\nEm qual fileira queres fazer uma mudanca? ");
    scanf("%d", &alt_fileira);

    printf("Qual poltrona na fileira %d? ", alt_fileira);
    scanf("%d", &alt_poltrona);
    
    printf("Qual o novo valor da poltrona (0 livre, 1 reservada, 2 ocupada)? ");
    scanf("%d", &novo_valor);

    // Evita valores fora do intervalo
    if (novo_valor < 0 || novo_valor > 2) {
        printf("Valor de poltrona inválido!\n");
        return 1;
    }

    // PARTE 4
    // Abre o arquivo no modo de leitura e escrita, 
    arq = fopen("cinema.txt", "r+");

    if (arq == NULL) {
        printf("Erro ao reabrir o arquivo.\n");
        return 1;
    }


    // Lê a primeira linha para obter as dimensões armazenadas
    fscanf(arq, "%d %d", &f_arq, &p_arq);

    // Valida se a posição solicitada existe no arquivo
    if (alt_fileira < 1 || alt_fileira > f_arq || alt_poltrona < 1 || alt_poltrona > p_arq) {
        printf("Posição informada está fora dos limites do arquivo!\n");
        fclose(arq);
        return 1;
    }

    // Bora iterar caractere por caractere para encontrar os números das poltronas?
    // Usando fgetc evitamos que o ponteiro se perca com quebras de linha e espaços
    while ((ch = fgetc(arq)) != EOF) {
        
        // Se o caractere for um número válido de poltrona ('0', '1' ou '2')
        if (ch >= '0' && ch <= '2') {
            
            // Verifica se chegamos na fileira e poltrona desejadas
            if (cont_f == alt_fileira && cont_p == alt_poltrona) {
                
                // Recua exatamente 1 byte (o tamanho do char)
                fseek(arq, -1, SEEK_CUR);
                
                // Sobrescreve com o novo número
                fprintf(arq, "%d", novo_valor);
                
                // Interrompe o loop pois o objetivo foi alcançado
                break; 
            }

            // Atualiza a contagem dos índices de poltronas e fileiras
            cont_p++;
            if (cont_p > p_arq) {
                cont_p = 1; // Reseta as poltronas para a próxima fileira
                cont_f++;   // Avança para a próxima fileira
            }
        }
    }

    fclose(arq);

    printf("\nPoltrona alterada com sucesso no arquivo cinema.txt.\n");

    return 0;
}