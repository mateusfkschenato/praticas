#include <stdio.h>

void simulaJogo(float *vida, float valor, char acao){

    switch (acao){

        case 'C':
            *vida = *vida + valor;                          // o ponteiro vida aqui da funcao apontará para a vida que está no main.
            printf("Acao: C\nNova vida: %f\n", *vida);      // ou seja, o que eu altero aqui vai alterar lá.
        break;                                              // se eu quisesse alterar aqui dentro da funcao algo que esa no main, deveria usar ponteiros tambem.

        case 'D':
            *vida = *vida - valor;
            printf("Acao: D\nNova vida: %f\n", *vida);
        break;

        case 'B':
            *vida = *vida + (0.05 * *vida);
            printf("Acao: B\nNova vida: %f\n", *vida);
        break;

        case 'V':
            *vida = *vida - (0.02 * *vida);
            printf("Acao: V\nNova vida: %f\n", *vida);
        break;

        default:
            printf("Acao: %c\nAcao invalida!\n", acao);
    }

}

int main(){
    float vida, valor;
    char acao, resposta;

    printf("Digite a vida inicial do personagem: ");
    scanf("%f", &vida);

    do {

            printf("\nDigite o valor a ser efetuado: ");
            scanf("%f", &valor);

            printf("\nEscolha a acao: \nC - Cura\nD - Dano\nB - Bonus de armadura\nV - Veneno\n");
            scanf(" %c", &acao);


            simulaJogo(&vida, valor, acao);             // aqui eu chamo a funcao. eu uso o & porque essa variavel vai mudar, e, para isso, usamos ponteiros.

            printf("Realizar mais uma acao?");
            scanf(" %c", &resposta);
    }

    while ((resposta == 'S') || (resposta == 's'));     // enquanto SIM. nao precisa inicializar antes pq o do while sempre executa no minimo 1 vez.


return 0;
}
