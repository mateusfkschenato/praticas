#include <stdio.h>
#include <string.h>
/*neste programa, o objetivo é o usuario inserir tres tipos de dados:
o primeiro eh uma string,
o segundo é um char
o terceiro eh um char

o que o programa faz é trocar todas as ocorrencias do segundo dado (char) que está na string pelo terceiro dado (char) */

int main () {
    char str[80];
    char charvelho;
    char charnovo;
    int i;
    int tam;
    int modificados = 0;

    tam = strlen(str); //atribuindo um numero inteiro ao tamanho da string

    printf("Qual a string?");
    gets (str); //Pegou a string escrita pelo usuario

    printf("Qual caractere vai cair fora?");
    scanf(" %c", &charvelho);

    printf("Qual caractere vai entrar no lugar do que tu acabou de digitar?");
    scanf(" %c", &charnovo);

    for (i=0; str[i] != '\0'; i++) { //Percorre a string escrita pelo usuario até o último indice antes do \0.

        if (str[i] == charvelho){//se for o charvelho, trocar por char novo
            str[i] = charnovo;
            modificados = modificados + 1;
        }
    }

    printf("\nNova string: %s. \n", str);

    printf("\nNumero de caracteteres modificados: %d. \n", modificados);



    return 0;
}
