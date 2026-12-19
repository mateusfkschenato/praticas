#include <stdio.h>
#define MAX 10000

void removevogal (char str1[], char str2[], int *tamstr1);  // Prototype

int main (){                                                // Main function
    char str1[MAX + 1];
    char str2[MAX + 1];
    int i = 0;
    int tamstr1 = 0;
    int tamstr2 = 0;

    printf("Escreva a string: ");
    fgets(str1, MAX + 1, stdin);

    removevogal(str1, str2, &tamstr1);

    printf("\nNova string: %s", str2);

    // Descobre o tamanho de str2

    for (i = 0; str2[i] != '\0'; i++){
        tamstr2++;
    }

    printf("Quantidade de vogais removidas: %d.\n", (tamstr1 - tamstr2)); // Nada mais é do que a diferença entre as quantidades de caracteres das duas strings


return 0;
}

void removevogal (char str1[], char str2[], int *tamstr1){  // Function that receives two strings and a pointer to an integer storing the size of the first string
    int i, j = 0;

    // Descobre o tamanho da string 1
    for (i = 0; str1[i] != '\0'; i++){
        (*tamstr1)++;
    }

    // Não põe as vogais em str2
    for (i = 0, j = 0; i < *tamstr1; i++){
        if (
            (str1[i] != 'a') && (str1[i] != 'A') &&
            (str1[i] != 'e') && (str1[i] != 'E') &&
            (str1[i] != 'i') && (str1[i] != 'I') &&
            (str1[i] != 'o') && (str1[i] != 'O') &&
            (str1[i] != 'u') && (str1[i] != 'U')
        ){
        str2[j] = str1[i];          // Este for dentro de for é complexo!
        j = j + 1;
        }
    }

    str2[j] = '\0';
}
