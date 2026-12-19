/* POR MATEUS SCHENATO EM 20 DE ,MARÇO DE 2026.
ESTE PROGRAMA LÊ A NOTA DE UM ALUNO A ATRIBUI O SEU CONCEITO CORRESPONDENTE, DE ACORDO COM A TABELA.
● 90 a 100 → A
● 80 a 89 → B
● 70 a 79 → C
● 60 a 69 → D
● abaixo de 60 → F:

O DADO DE ENTRADA DESTE PROGRAMA É A NOTA FINAL DO ALUNO, ISTO É, UM VALOR INTEIRO DE 0 A 100.
O DADO DE SAIDA DESTE PROGRAMA É O CONCEITO CORRESPONDENTE À NOTA FINAL DO ALUNO, ISTO É, UM CARACTERE MAIÚSCULO QUE PODE SER A, B, C, D, E, OU F.

O OBJETIVO DESTE PROGRAMA É VERIFICAR O CONCEITO DE UM ALUNO NO BRASIL A PARTIR DE SUA NOTAS FINAL.
*/

#include <stdio.h>

int main() {
    int nota1;
    int nota2;

    printf("Sua nota final vai de 0 até 100.\nQual a sua nota final? ");
    scanf("%d", &nota1);

    nota2 = (nota1 / 10);

     if (nota2 > 0 && nota2 < 100) {
        switch (nota2) {

        case 10:
        case 9:
            printf("Seu conceito é A! Você mitou!");
            break;

        case 8:
            printf("Seu conceito é B. Muito bem!");
            break;

        case 7:
            printf("Seu conceito é C. Você pode ser mais.");
            break;

        case 6:
            printf("Seu conceito é D. Passou, mas com a cueca na mão.");
            break;

        default:
            printf("Infelizmente, seu conceito é F. Sinto muito.");
        }
    } else
    printf("Você não atribuiu um valor numérico que representa um conceito.");


return 0;
}

