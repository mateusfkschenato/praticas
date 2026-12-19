#include <stdio.h>

int potencia(int a, int b){    // funcao que recebe dois inteiros e devolve um valor inteiro correspondente a potenciacao de a elevado a b
int i;
int c;             // variavel auxiliar que sempre tem o mesmo valor, de a
c = a;
int resultado;

for (i=0;i<(b-1);i++){
        a = a * c;
}

return(a);
}

int main () {
    int a, b, p, i;
    printf("Entre A: ");
    scanf("%d", &a);

    printf("\nEntre B: ");
    scanf("%d", &b);

    p = potencia(a, b);                                     // faz a funcao agir
    printf("\nO resultado de %d^%d eh %d ", a, b, a);
    for (i=0; i<(b-1); i++){
        printf("x %d ", a);
    }
    printf("= %d.", p);
return 0;


}
