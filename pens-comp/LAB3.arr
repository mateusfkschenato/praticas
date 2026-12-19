use context dcic2024

include image
# Importa funções e constantes da biblioteca de pokemon
include url("https://lucasalegre.github.io/pensamento-computacional/src/data/labs/pokemon-lib3.arr")


#| 
    Exercício 1: Estrutura: Pokémons e Movimentos
|#


data Pokemon:
    # Estrutura para representar um Pokemon
    pokemon(
      nome :: String,
      id :: Number,
      tipo :: TipoPokemon,
      hp :: Number,
      max-hp :: Number
      )
      
end

# Constantes:
BULBASAUR :: Pokemon = pokemon("Bulbasaur", 1, GRASS, 20, 45)
CHARMANDER :: Pokemon = pokemon("Charmander", 4, FIRE, 39, 39)
SQUIRTLE :: Pokemon = pokemon("Squirtle", 7, WATER, 44, 44)
PSYDUCK :: Pokemon = pokemon("Psyduck", 54, WATER, 50, 50)
MEWTWO :: Pokemon = pokemon("Mewtwo", 150, PSYCHIC, 106, 106)

data Movimento:
    # Um movimento pokemon pode ser de ataque ou cura:
  |ataque(
      nome :: String, 
      tipo :: TipoPokemon, 
      dano :: Number # dano causado pelo ataque
      )
  |cura(
      nome :: String,
      cura :: Number # pontos de vida curados
      )
end

# Constantes movimentos:

EMBER = ataque("Ember", FIRE, 40)
TACKLE = ataque("Tackle", NORMAL, 40)
SLEEP = cura("Sleep", 40)




fun barra-hp(p :: Pokemon) -> Image:
    doc: "Dado um pokemon, gera uma imagem da sua barra de pontos de vida (HP). A barra é verde se o HP for maior que 75%, amarela se o HP for maior que 25% e vermelha se o HP for menor ou igual a 25%."
    porcentagem-vida = p.hp / p.max-hp
    cor = ask:
            | porcentagem-vida > 0.75 then: "green"
            | porcentagem-vida > 0.25 then: "yellow"
            | otherwise: "red"
        end
    borda = rectangle(CARTA-LAR, 20, "outline", "black")
    barra = overlay-align("left", "top", rectangle(CARTA-LAR * porcentagem-vida, 20, "solid", cor), borda)
    texto-hp = text("HP: " + num-to-string(p.hp) + " / " + num-to-string(p.max-hp), 10, "black")

    overlay-align("center", "center", texto-hp, barra)
end

fun desenha-pokemon(p :: Pokemon) -> Image:
    doc: "Dado um Pokemon, devolve uma imagem deste Pokemon."
    # Definições Locais:
    # Gera imagem do pokemon sobre o círculo
    pokemon-sobre-circulo = overlay(img-pokemon(p.id), circle(60, "solid", "white"))
    # Gera fundo com o pokemon
    fundo-com-pokemon = overlay(pokemon-sobre-circulo, seleciona-fundo(p.tipo))
    # Gera carta com o tipo
    carta-com-tipo = overlay-align("middle", "bottom", text(tipo-to-string(p.tipo), 20, "black"), fundo-com-pokemon)
    # Gera carta com o nome
    carta-com-nome = overlay-align("middle", "top", text(p.nome, 20, "black"), carta-com-tipo)
    # Gera carta final com a borda
    carta-final = overlay-align("center", "center", carta-com-nome, BORDA)
    # Coloca barra de vida
    carta-com-hp = above(barra-hp(p), carta-final)

    # Expressão:
    carta-com-hp
end


# Veja o resultado de desenha-pokemon para suas constantes criadas:
desenha-pokemon(BULBASAUR)
# ...

#| 
    Exercício 2: Time Pokémon
|#


data Time:
    # Um Time é uma lista de Pokemons
    # um time ou eh a lista vazia 
  | time-vazio
    #ou eh uma lista que contem um primeiro elementio mais o resto da lista
  | inserir-pokemon(prim-pokemon :: Pokemon, resto-time :: Time )
    
end

# Constantes do tipo time:
T1 = time-vazio
T2 = inserir-pokemon(PSYDUCK, time-vazio)
T3 = inserir-pokemon(SQUIRTLE, inserir-pokemon(MEWTWO, T2))
#T4 = inserir-pokemon(BULBASAUR, inserir-pokemon(CHARMANDER, inserir-pokemon(SQUIRTLE)))


#| 
    Exercício 3: Extraindo Times de Pokémons da Tabela
|#

fun extrai-pokemon-tabela(id :: Number, table :: Table) -> Pokemon:
    doc: "Dado um id e uma tabela de pokemons, devolve o pokemon correspondente a este id nesta tabela."
  linha = filter-with(table, lam(row): row["id"] == id end).row-n(0)

  pokemon(
    linha["name"], #nome
    linha["id"], #id
    string-to-tipo(linha["type1"]), #tipo
    linha["hp"], #hp
    linha["hp"] #hp max
    )
  
where:
    extrai-pokemon-tabela(1, POKE-DATA) is pokemon("Bulbasaur", 1, GRASS, 45, 45)
  extrai-pokemon-tabela(54, POKE-DATA) is pokemon("Psyduck", 54, WATER, 50, 50)
  
end


fun cria-time(tabela :: Table, lista-ids :: List<Number>) -> Time:
    doc: "Dada uma tabela de pokemons e uma lista de IDs, devolve um time com todos os pokemons desta tabela."
  cases(List<Number>) lista-ids:
  # Se a lista for vazia, então devolver o time vazio
    | empty => time-vazio
  # Senão, montar uma lista com:
    | link(prim-id, resto-ids) =>
  
  
      inserir-pokemon(
        # pokemon que corresponde ao primeiro id da lista de ids.
        extrai-pokemon-tabela(prim-id, tabela),
          # a lista de pokemons cujos ids estao no resto da lista de ids.
        cria-time(tabela, resto-ids))
  end
          
where:
  cria-time(POKE-DATA, [list: 1, 4, 7, 54, 150])
end

#| 
    Exercício 4: Atualizando o HP de um Pokemon
|#
atualiza-hp :: Pokemon, Number -> Pokemon
fun atualiza-hp(pok, valor):
  doc: "..."
  
  novo-hp = 
    ask:
    # se valor for positivo e a soma do hp do pokemon com o valor for maior que o hp maximo do pokemon, entao o novo hp será o hp maximo do pokemon
      | (valor >= 0) and ((valor + pok.hp) > pok.max-hp)  then: pok.max-hp
      | (valor >= 0) and ((valor + pok.hp) <= pok.max-hp) then: valor + pok.hp
      | (valor < 0) and ((valor + pok.hp) < 0) then: 0
      | otherwise: valor + pok.hp
    end
  
  pokemon(
    pok.nome,
    pok.id,
    pok.tipo,
    novo-hp,
    pok.max-hp   
    )
 where:
      atualiza-hp(BULBASAUR, 10) is pokemon("Bulbasaur", 1, GRASS, 30, 45)
      atualiza-hp(BULBASAUR, 50) is pokemon("Bulbasaur", 1, GRASS, 45, 45)
      atualiza-hp(BULBASAUR, -10) is pokemon("Bulbasaur", 1, GRASS, 10, 45)
      atualiza-hp(BULBASAUR, -100) is pokemon("Bulbasaur", 1, GRASS, 0, 45)
end


#| 
    Exercício 5: Ataques entre Pokémons
|#

# fun aplica-movimento
#     ...
# where:
# aplica-movimento(BULBASAUR, EMBER) is pokemon("Bulbasaur", 1, GRASS, 0, 45)
# end


#| 
    Exercício 6: Aplicando um Movimento a um Time
|#

# fun aplica-movimento-no-time(t :: Time, m :: Movimento) -> Time:
    # Se a lista for vazia, então [...]

    # Senão, []
        # [fazer algo com] [primeiro elemento da lista]
        # [solucionar problem para] [resto da lista]
# where:
#     ...
# end
