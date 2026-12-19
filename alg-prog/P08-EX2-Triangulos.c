#include <stdio.h>

int classificatri (){                         // funcao que recebe nada e devolve um valor que corresponde a os lados formarem um triangulo ou nao
float a, b, c;
    printf("\nDigite o primeiro lado: ");
    scanf("%f", &a);
    printf("\nDigite o segundo lado: ");
    scanf("%f", &b);
    printf("\nDigite o terceiro lado: ");
    scanf("%f", &c);

    if ((a < b + c) && (b < a + c) && (c < a + b)){
            if ((a == b) && (a == c) && (b == c)){   // equilatero
                return 1;
            }

            else if((a == b) || (a == c) || (b == c)){ //isoceles
                return 2;

            }
            else // escaleno
                return 3;
    }
        else {                  // nao formam triangulo
            return 0;
        }
}

int verificatri (){ // funcao que nao recebe nada e devolve um inteiro correspondente a o triangulo poder ser formado a partir dos lados fornecidos pelo pusuario ou nao.
    float a, b, c;
    printf("\nDigite o primeiro lado: ");
    scanf("%f", &a);
    printf("\nDigite o segundo lado: ");
    scanf("%f", &b);
    printf("\nDigite o terceiro lado: ");
    scanf("%f", &c);

    if ((a < b + c) && (b < a + c) && (c < a + b)){           // o triangulo existe
        return 1;
        }
        else {                                                //o trianglo nao existe
            return 0;
        }
}

int menu(){
    int opcao, pode1, pode2;
    printf("Qual opcao?\n1 - Verificar se tres lados formam um triangulo\n2 - Classificar um triangulo pelo tamanho dos lados\n3 - Sair\n\n");
    scanf("%d", &opcao);

    switch(opcao) {
        case 1:
            pode1 = verificatri();

            if (pode1 == 1)
                printf("\nPode!\n\n");
            else
                printf("\nNao pode.\n\n");

            menu();
            break;


        case 2:
            pode2 = classificatri();

            if (pode2 == 0)
                printf("\nOs lados infelizmente nao formam um triangulo.\n\n");

            else if (pode2 == 1)
                printf("\nO seu triangulo eh equilatero.\n\n");

            else if (pode2 == 2)
                printf("\nO seu triangulo eh isoceles.\n\n");

            else if (pode2 == 3)
                printf("\nO seu triangulo eh escaleno.\n\n");

            menu();
            break;

        case 3:
            printf("Adeus!\n");
            return 0;

    }
}

int main(){
    menu();
return 0;
}
