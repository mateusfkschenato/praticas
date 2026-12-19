#include <stdio.h>
#define NMAX 20

// Protótipos
int somaRec(int v[], int n);
int contaParesRec(int v[], int n);


// Corpo das Funções
int somaRec(int v[], int n){
    // v[] é o vetor em questão
    // (n - 1) é o tamanho do vetor
    // n é o índice do último elemento do vetor

    if (n == - 1){   // caso base: meu vetor é vazio (soma é zero)
        return 0;
    }

   else if (n == 0){  // caso base: meu vetor só tinha um elemento (soma é ele próprio)
    return v[n];
   }


   else {       // caso recursivo: meu vetor não é vazio
    return v[n] + somaRec(v, n - 1);    // chama função, mas, dessa vez, o parâmetro é o penúltimo elemento do meu vetor
                                        // na próxima, o parâmetro será o antepenúltimo elemento do vetor,
                                        // até que o meu vetor esteja vazio (caso base => zero)
   }

}

int contaParesRec(int v[], int n){
    // v[] é o vetor em questão
    // (n - 1) é o tamanho do vetor
    // n é o índice do último elemento do vetor
    
    int i = 0; // Variável iterativa, vai contar os pares.
    
    if (n == - 1){   // caso base: meu vetor é vazio (quantidade de pares é zero)
        return 0;
    }

    if (n == 0){    // caso base: o vetor é tem uma posição apenas
       if (v[0] % 2 == 0){
       i++;
       }
       return i;
    }

    else {          // caso recursivo: o vetor tem mais de uma posição
        if (v[n] % 2 == 0){         // se o último elemento é par, aumenta o contador
            i++;
        }

        return i + contaParesRec(v, n - 1);     // chama função, mas, dessa vez, verifica o penúltimo elemento do meu vetor
                                                // na próxima, verificar-se-á com o antepenúltimo elemento do vetor,
                                                // até que o meu vetor esteja vazio (caso base => zero)
    }

}
// Main Function
int main (){
    int tamanho = 0;
    int vetor[NMAX] = {0};
    int i = 0;

    printf("Qual o tamanho do vetor? ");
    scanf("%d", &tamanho);

    while (i < tamanho) {
        printf("Digite o elemento %d: ", i+1);
        scanf("%d", &vetor[i]);
        i++;
    }

    // eu devo colocar como parametro "tamanho - 1" pois, se o vetor tem 5 posições, então v[5] não existe: ele vai só até v[4].
    printf("\nA soma dos elementos do vetor eh: %d.\n", somaRec(vetor, tamanho-1));
    printf("A quantidade de elementos pares do vetor eh: %d.\n", contaParesRec(vetor, tamanho-1));

    return 0;
}