
/*Escreva um programa que leia uma sequência de até NMAX = 100 números inteiros positivos,
armazenando-os em um vetor unidimensional. A leitura deve continuar até que o número 0 seja digitado ou até
que o vetor esteja cheio. O programa deve garantir que o usuário informe apenas números inteiros positivos
entre 1 e 20 (inclusive). O valor 0 deve apenas encerrar a leitura e não deve ser armazenado.
Depois da leitura, o programa deve calcular e informar:
a) o total de números armazenados;
b) quantas vezes cada um desses valores foi informado;
c) a frequência absoluta e a porcentagem relativa (com uma casa decimal) de cada número distinto informado A
soma das porcentagens pode apresentar pequena diferença devido a arredondamentos.
Exemplo de execução 1:
Digite um numero: 12
Digite um numero: 8
Digite um numero: 20
Digite um numero: 3
Digite um numero: 8
Digite um numero: 5
Digite um numero: 0
Total armazenado: 6
Media: 9.33
Frequencia:
- 3 apareceu 1 vez (16.7%)
- 5 apareceu 1 vez (16.7%)
- 8 apareceu 2 vezes (33.3%)
- 12 apareceu 1 vez (16.7%)
- 20 apareceu 1 vez (16.7%)
*/

#include <stdio.h>
#include <string.h>
#define NMAX 50


int main () {
    int vetor[NMAX] = {0};
    int rodadas = 0;
    int valorDigitado = 1;
    float somaValoresDigitados = 0;
    int i = 0;
    int j = 0;
    int k = 0;
    int sendoAveriguado = 0; // valor que esta vendo se tem outro igual a ele
    int quantidadeDeVezesQueApareceu;
    int valorJaAveriguado = 0; //flag: 0 é false, 1 é true.



    while(rodadas < NMAX && valorDigitado > 0 && valorDigitado < 21)
    {
        valorDigitado = 0;
        printf("Digite um valor: ");
        scanf("%d", &valorDigitado);
        if(valorDigitado > 0 && valorDigitado < 21)
        {
        vetor[rodadas] = valorDigitado;
        rodadas++;
        somaValoresDigitados = somaValoresDigitados + valorDigitado;
        }
    }

    printf("\n\nRESULTADOS\n\n");
    printf("Total armazenado: %d.\n", rodadas);
    printf("A media dos valores armazenados foi %f.\n\n", somaValoresDigitados/rodadas);

    for(i = 0; i < rodadas; i++) {
        sendoAveriguado = vetor[i];
        valorJaAveriguado = 0;

        for (int k = 0; k < i; k++) { // verifica se já apareceu antes olhando para os elementos anteriores.
            if (vetor[k] == sendoAveriguado) {
                valorJaAveriguado = 1;
                    }
                }

        if (valorJaAveriguado == 0) // APENAS EXECUTA se não tiver sido averiguado
            {
            quantidadeDeVezesQueApareceu = 0;
            for(j = 0; j < rodadas; j++) {
                if(vetor[j] == sendoAveriguado) {
                    quantidadeDeVezesQueApareceu++;
                        }
                    }

                if (quantidadeDeVezesQueApareceu == 1)
                    printf("%d apareceu 1 vez (%.1f%%).\n", sendoAveriguado, (float)(100.0 * quantidadeDeVezesQueApareceu /rodadas));
                else {
                    printf("%d apareceu %d vezes (%.1f%%).\n", sendoAveriguado, quantidadeDeVezesQueApareceu, (float)(100.0 * quantidadeDeVezesQueApareceu/rodadas));
                 }
                }
            }

    return 0;
}
