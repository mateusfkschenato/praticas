use context starter2024

#|
    Este arquivo contém um modelo para a solução dos exercícios do Laboratório 1 de INF05008 - Pensamento Computacional.

    Prof. Lucas N. Alegre 
|#


#|
    Constantes Úteis (Exercício 2)
|#

CARTA-ALT = 175
CARTA-LAR = 125

# Imagens de pokemons da internet preparadas para a atividade
BULBASAUR-IMG = scale(0.75, image-url("https://raw.githubusercontent.com/HybridShivam/Pokemon/master/assets/thumbnails-compressed/001.png"))
SQUIRTLE-IMG = scale(0.75, image-url("https://raw.githubusercontent.com/HybridShivam/Pokemon/master/assets/thumbnails-compressed/007.png"))
CHARMANDER-IMG = scale(0.75, image-url("https://raw.githubusercontent.com/HybridShivam/Pokemon/master/assets/thumbnails-compressed/004.png"))
PIKACHU-IMG = scale(0.75, image-url("https://raw.githubusercontent.com/HybridShivam/Pokemon/master/assets/thumbnails-compressed/025.png"))

#| 
    Exercício 1
|#

# TODO: Defina as constantes de texto para os ataques e efeitos
ATAQUE = "Attack"
DEFESA = "Defense"
EFEITO-NAOEFETIVO = "Not very effective"
EFEITO-EFETIVO = "Effective"
EFEITO-SUPEREFETIVO = "Super effective!"

# TODO: Defina as constantes para representar os tipos (ex: TYPE-NORMAL)

TYPE-FIRE = "FIRE"
TYPE-WATER = "WATER"
TYPE-GRASS = "GRASS"
TYPE-ELECTRIC = "ELECTRIC"
TYPE-NORMAL = "NORMAL"

#|
    Exercício 2
|#

# TODO: Defina as imagens para os fundos de cartas usando rectangle e solid (ex: FUNDO-NORMAL)

FUNDO-FIRE = rectangle(CARTA-LAR, CARTA-ALT, "solid", "red")
FUNDO-WATER = rectangle(CARTA-LAR, CARTA-ALT, "solid", "blue")
FUNDO-GRASS = rectangle(CARTA-LAR, CARTA-ALT, "solid", "green")
FUNDO-ELECTRIC = rectangle(CARTA-LAR, CARTA-ALT, "solid", "yellow")
FUNDO-NORMAL = rectangle(CARTA-LAR, CARTA-ALT, "solid", "dark-gray")

# TODO: Defina a MESA (com circle) e a BORDA (com rectangle e outline)

MESA = circle((20 + CARTA-ALT), "solid", "light-gray")
BORDA = rectangle((CARTA-LAR + 10), (CARTA-ALT + 10), "outline", "black")
#| 
    Exercício 3
|#

fun seleciona-fundo(tipo :: String) -> Image:
    doc: "Dado o tipo da carta, devolve a imagem de fundo correspondente a este tipo."
    # TODO: Implemente usando ask
  ask: 
    | tipo == TYPE-NORMAL then: FUNDO-NORMAL
    | tipo == TYPE-FIRE then: FUNDO-FIRE
    | tipo == TYPE-WATER then: FUNDO-WATER
    | tipo == TYPE-GRASS then: FUNDO-GRASS
    | tipo == TYPE-ELECTRIC then: FUNDO-ELECTRIC
  end
  
where:
    # TODO: Escreva testes para as cores
  seleciona-fundo(TYPE-FIRE) is (FUNDO-FIRE) 
end

fun seleciona-imagem-pokemon(nome :: String) -> Image:
    doc: "Dado o nome do pokemon, devolve a imagem correspondente a este pokemon."
    # TODO: Implemente usando ask
  ask:
    | nome == "Bulbasaur" then: BULBASAUR-IMG
    | nome == "Charmander" then: CHARMANDER-IMG
    | nome == "Squirtle" then: SQUIRTLE-IMG
    | nome == "Pikachu" then: PIKACHU-IMG
  end
    
where:
    # TODO: Escreva testes para as imagens dos pokemon
  seleciona-imagem-pokemon("Bulbasaur") is BULBASAUR-IMG
  seleciona-imagem-pokemon("Pikachu") is PIKACHU-IMG
end


#| 
    Exercício 4
|#

# Dica: Para sobrepor imagens de forma alinhada, você pode usar a função overlay-align(horizontal, vertical, imagem-frente, imagem-tras). 
# Os dois primeiros parâmetros indicam o alinhamento. Exemplo: overlay-align("middle", "bottom", img1, img2) 

fun cria-carta(nome :: String, tipo :: String) -> Image:
    doc: "Dado o nome do Pokemon e o tipo da carta, devolve uma imagem com a carta montada."
    # Coloca a borda sobre a carta
  overlay-align("center", "middle",
        # Coloca o nome no topo da carta
    overlay-align("center", "top", text(nome, 20, "black"), 
            # Coloca o tipo na parte inferior da carta
      overlay-align("center", "bottom", text(tipo, 20, "black"),
                # Coloca o fundo da carta
        overlay(
                    # Coloca a imagem do pokemon sobre o círculo branco
          overlay(seleciona-imagem-pokemon(nome), circle(60, "solid", "white")),
          seleciona-fundo(tipo)))), BORDA)
        
        
end

# PARE E PENSE: Você está usando as constanges definidas no primeiro exercício? Qual a importância ou vantagem de usá-las ao criar novas funções?


# Teste a sua funcão de construir cartas (remova o # abaixo para executar quando sua função estiver pronta):
#cria-carta("Bulbasaur", TYPE-GRASS)
#cria-carta("Pikachu", TYPE-ELECTRIC)


#| 
    Exercício 5
|#

fun verifica-efeito(tipo-ataque :: String, tipo-defesa :: String) -> String:
    doc: ```Dado o tipo de ataque e o tipo de defesa, devolve uma string indicando o efeito do ataque (sem efeito, não efetivo, efetivo ou super efetivo).
    Tabela de vantagens: https://pokemondb.net/type
    ```
    # TODO: Implemente as regras de vantagens. Use condicionais (ask) aninhados!
  ask:
    |(tipo-ataque == TYPE-FIRE) and (tipo-defesa == TYPE-GRASS) then: EFEITO-SUPEREFETIVO
    |(tipo-ataque == TYPE-FIRE) and (tipo-defesa == TYPE-FIRE) then: EFEITO-NAOEFETIVO
    |(tipo-ataque == TYPE-FIRE) and (tipo-defesa == TYPE-WATER) then: EFEITO-NAOEFETIVO
    |(tipo-ataque == TYPE-WATER) and (tipo-defesa == TYPE-WATER) then: EFEITO-NAOEFETIVO
          |(tipo-ataque == TYPE-WATER) and (tipo-defesa == TYPE-GRASS) then: EFEITO-NAOEFETIVO
          |(tipo-ataque == TYPE-WATER) and (tipo-defesa == TYPE-FIRE) then: EFEITO-SUPEREFETIVO
          |(tipo-ataque == TYPE-GRASS) and (tipo-defesa == TYPE-GRASS) then: EFEITO-NAOEFETIVO
          |(tipo-ataque == TYPE-GRASS) and (tipo-defesa == TYPE-FIRE) then: EFEITO-NAOEFETIVO
          |(tipo-ataque == TYPE-GRASS) and (tipo-defesa == TYPE-WATER) then: EFEITO-SUPEREFETIVO
          |(tipo-ataque == TYPE-ELECTRIC) and (tipo-defesa == TYPE-WATER) then: EFEITO-SUPEREFETIVO
          |(tipo-ataque == TYPE-ELECTRIC) and (tipo-defesa == TYPE-GRASS) then: EFEITO-NAOEFETIVO
          |(tipo-ataque == TYPE-ELECTRIC) and (tipo-defesa == TYPE-ELECTRIC) then: EFEITO-NAOEFETIVO
    |(tipo-ataque == TYPE-GRASS) and (tipo-defesa == TYPE-ELECTRIC) then: EFEITO-NAOEFETIVO
  end
    
      
where:
    # TODO: Escreva testes documentando algums casos de vantagens.
  verifica-efeito(TYPE-FIRE, TYPE-GRASS) is (EFEITO-SUPEREFETIVO)
end


#| 
    Exercício 6
|#

fun desenha-cenario(nome-atacante :: String, tipo-atacante :: String, nome-defensor :: String, tipo-defensor :: String) -> Image:
    doc: "Dados o nome e o tipo de um Pokémon atacante e de um Pokémon defensor, desenha uma imagem colocando as cartas lado a lado em cima da MESA (ATAQUE na esquerda e DEFESA na direita), escrito 'Attack' em cima da carta atacante e 'Defense' em cima da carta defendendo, e o resultado do efeito embaixo da MESA."
    # Coloca o resultado abaixo da imagem
  above(
        # Coloca a mesa abaixo das cartas
    overlay-align("center", "center",
            # Coloca as cartas lado a lado
      beside(
                # Cria carta ataque
        above(text(ATAQUE, 20, "black"), cria-carta(nome-atacante, tipo-atacante)),
                # Cria carta defesa
        above(text(DEFESA, 20, "black"), cria-carta(nome-defensor, tipo-defensor))), MESA), 
    text(verifica-efeito(tipo-atacante, tipo-defensor), 20, "black"))
end

# Após implementar tudo, remova os comentários da linha abaixo e veja o resultado da batalha!

 desenha-cenario(
  "Squirtle",
  TYPE-WATER,
    "Charmander",
    TYPE-FIRE
)
