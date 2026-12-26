#
#   Visualizador de Memoria para RISC-V (RV32IM)
#   INF01075 - Arquitetura de Computadores - 2026/2 - Mateus Schenato
#
#   Implementa a Especificacao e o Descritivo para Implementacao:
#     - Fase 1: pergunta endereco (hex), agrupamento (1/2/3) e base (H/D/B)
#     - Fase 2: exibe blocos de 16 bytes a partir da linha 3 (contando de 0);
#               S = bloco seguinte, W = bloco anterior, Q = encerra
#
#   Perifericos (E/S mapeada em memoria, somente polling):
#     Teclado 0x06000000: +0 DADO (lbu), +4 STATUS (bit 0 = ha tecla)
#     Tela    0x06001000: +0 DADO (sb),  +4 STATUS (bit 0 = pronta)
#
#   Convencao de chamada: argumentos em a0/a1, retorno em a0.
#   As sub-rotinas preservam s0-s11 (salvos na pilha quando usados).
#   putc e getc alteram apenas t0, t1 e a0.
#
#   ------------------------------------------------------------------
#   GUIA RAPIDO PARA LER ESTE ARQUIVO
#   ------------------------------------------------------------------
#   Registradores (cada um guarda 32 bits):
#     zero      sempre vale 0
#     ra        "return address": endereco para onde a sub-rotina volta
#     sp        "stack pointer": topo da pilha (memoria de rascunho)
#     a0, a1    argumentos que se passam para uma sub-rotina; a0 tambem
#               e o valor que ela devolve
#     t0..t6    temporarios: qualquer sub-rotina pode estragar
#     s0..s11   salvos: quem usa tem que guardar e devolver como estavam
#
#   Notacao: 4(t0) significa "o endereco t0 + 4".
#   Uma linha "nome:" e um ROTULO: da nome a um ponto do codigo,
#   para onde os pulos (j, beq, call...) podem ir.
#   ------------------------------------------------------------------
#

        .equ    TECLADO,        0x06000000      # define a constante TECLADO = 0x06000000 (endereco base do teclado)
        .equ    TELA,           0x06001000      # define a constante TELA = 0x06001000 (endereco base da tela)
        .equ    RAM_INICIO,     0x80000000      # define a constante RAM_INICIO = 0x80000000 (primeiro byte da RAM)
        .equ    ULTIMO_BLOCO,   0x87FFFFF0      # define a constante ULTIMO_BLOCO = 0x87FFFFF0 (ultimo inicio de bloco que cabe na RAM)
        .equ    COLUNAS,        60              # define a constante COLUNAS = 60 (largura da tela)
        .equ    LINHAS,         15              # define a constante LINHAS = 15 (altura da tela)
        .equ    LINHA_DADOS,    3               # define a constante LINHA_DADOS = 3 (4a linha, contando de 0, onde comecam os blocos)
        .equ    ENTER,          0x0D            # define a constante ENTER = 0x0D (codigo que a tecla Enter envia)
        .equ    ESC,            0x1B            # define a constante ESC = 0x1B (inicio dos comandos da tela)


        .section .text                          # avisa o montador: o que vem a seguir sao instrucoes (secao de codigo)
        .globl  _start                          # torna o rotulo _start visivel ao linker, que comeca o programa por ele

#=====================================================================
#   Programa principal
#   Registradores usados:
#     s0 = endereco do bloco atual      s3 = base ('H', 'D', 'B' ou 0)
#     s1 = digitos lidos (fase 1)       s4 = L (linhas por bloco)
#     s2 = agrupamento (1, 2 ou 3)      s5 = linha atual da tela
#=====================================================================
_start:                                         # rotulo: primeira instrucao executada pelo programa
        la      sp, pilha_topo                  # coloca em sp o endereco de pilha_topo: a pilha passa a comecar ali

        # Limpa a tela linha a linha (o cursor nao passa sozinho
        # para a linha seguinte, por isso 60 espacos por linha)
        li      s0, 0                           # coloca 0 em s0 (s0 = numero da linha que sera limpa)
limpar_tela:                                    # rotulo: inicio do laco que limpa as 15 linhas
        mv      a0, s0                          # copia s0 para a0 (a0 = argumento: qual linha limpar)
        call    limpar_linha                    # chama a sub-rotina limpar_linha (guarda em ra o ponto de volta)
        addi    s0, s0, 1                       # soma 1 em s0 (passa para a proxima linha)
        li      t0, LINHAS                      # coloca 15 em t0
        blt     s0, t0, limpar_tela             # se s0 < t0 (ainda nao limpou as 15), pula para limpar_tela

#---------------------------------------------------------------------
#   Pergunta 1: endereco inicial (linha 0)
#---------------------------------------------------------------------
p1_endereco:                                    # rotulo: (re)comeca a pergunta 1 do zero
        li      a0, 0                           # coloca 0 em a0 (argumento: linha 0)
        call    limpar_linha                    # chama limpar_linha: apaga a linha 0 e deixa o cursor no inicio
        la      a0, msg_endereco                # coloca em a0 o endereco do texto msg_endereco
        call    puts                            # chama puts: escreve na tela o texto apontado por a0
        li      s0, 0                           # coloca 0 em s0 (s0 = valor do endereco montado ate agora)
        li      s1, 0                           # coloca 0 em s1 (s1 = quantos digitos ja foram digitados)

p1_laco:                                        # rotulo: le e trata um caractere por volta
        call    getc                            # chama getc: espera uma tecla e devolve em a0 (se for Q, encerra)
        li      t0, ENTER                       # coloca 0x0D (Enter) em t0
        beq     a0, t0, p1_enter                # se a0 == t0 (tecla foi Enter), pula para p1_enter
        li      t0, 0x0A                        # coloca 0x0A (LF, outra forma de Enter) em t0
        beq     a0, t0, p1_enter                # se a0 == t0 (tecla foi LF), pula para p1_enter

        li      t0, 8                           # coloca 8 em t0 (maximo de digitos)
        beq     s1, t0, p1_endereco             # se s1 == 8 (ja tinha 8 digitos, este seria o 9o), pula para p1_endereco: resposta invalida

        mv      s2, a0                          # copia a tecla de a0 para s2 (para escrever na tela depois)
        call    digito_hex                      # chama digito_hex: converte o caractere em a0 para 0-15, ou -1 se invalido
        bltz    a0, p1_endereco                 # se a0 < 0 (caractere invalido), pula para p1_endereco: repete a pergunta
        slli    s0, s0, 4                       # desloca s0 4 bits para a esquerda (abre espaco para o novo digito)
        or      s0, s0, a0                      # faz s0 = s0 OR a0 (encaixa o digito nos 4 bits da direita)
        addi    s1, s1, 1                       # soma 1 em s1 (mais um digito lido)
        mv      a0, s2                          # copia s2 para a0 (a0 = o caractere digitado)
        call    putc                            # chama putc: escreve o caractere na tela (eco)
        j       p1_laco                         # pula para p1_laco (le o proximo caractere)

p1_enter:                                       # rotulo: chegou aqui quando a tecla foi Enter
        beqz    s1, p1_endereco                 # se s1 == 0 (Enter sem nenhum digito), pula para p1_endereco: invalido
        li      t0, RAM_INICIO                  # coloca 0x80000000 em t0
        bltu    s0, t0, p1_endereco             # se s0 < t0 sem sinal (endereco antes da RAM), pula para p1_endereco: invalido
        li      t0, ULTIMO_BLOCO                # coloca 0x87FFFFF0 em t0
        bltu    t0, s0, p1_endereco             # se t0 < s0 sem sinal (bloco passaria do fim da RAM), pula para p1_endereco: invalido
        la      t0, endereco                    # coloca em t0 o endereco da variavel "endereco"
        sw      s0, 0(t0)                       # escreve s0 (4 bytes) na memoria em t0+0: salva o endereco digitado

#---------------------------------------------------------------------
#   Pergunta 2: agrupamento (linha 1)
#---------------------------------------------------------------------
p2_agrupamento:                                 # rotulo: (re)comeca a pergunta 2
        li      a0, 1                           # coloca 1 em a0 (argumento: linha 1)
        call    limpar_linha                    # chama limpar_linha: apaga a linha 1
        la      a0, msg_agrupamento             # coloca em a0 o endereco do texto msg_agrupamento
        call    puts                            # chama puts: escreve a pergunta na tela
        call    getc                            # chama getc: espera uma tecla e devolve em a0
        li      t0, '1'                         # coloca o codigo ASCII de '1' (0x31) em t0
        bltu    a0, t0, p2_agrupamento          # se a0 < '1' (tecla invalida), pula para p2_agrupamento: repete
        li      t0, '3'                         # coloca o codigo ASCII de '3' (0x33) em t0
        bltu    t0, a0, p2_agrupamento          # se a0 > '3' (tecla invalida), pula para p2_agrupamento: repete
        mv      s2, a0                          # copia a tecla ('1', '2' ou '3') para s2
        call    putc                            # chama putc: escreve a tecla na tela (eco, ela ainda esta em a0)
        addi    s2, s2, -'0'                    # subtrai '0' de s2: transforma o caractere '1'..'3' no numero 1..3
        la      t0, agrupamento                 # coloca em t0 o endereco da variavel "agrupamento"
        sw      s2, 0(t0)                       # escreve s2 (4 bytes) em t0+0: salva o agrupamento escolhido

#---------------------------------------------------------------------
#   Pergunta 3: base (linha 2) - nao e feita no agrupamento ASCII
#---------------------------------------------------------------------
        li      s3, 0                           # coloca 0 em s3 (base 0 = "nao se aplica", caso do ASCII)
        li      t0, 1                           # coloca 1 em t0 (codigo do agrupamento ASCII)
        beq     s2, t0, p3_fim                  # se s2 == 1 (ASCII), pula para p3_fim sem fazer a pergunta 3

p3_base:                                        # rotulo: (re)comeca a pergunta 3
        li      a0, 2                           # coloca 2 em a0 (argumento: linha 2)
        call    limpar_linha                    # chama limpar_linha: apaga a linha 2
        la      a0, msg_base                    # coloca em a0 o endereco do texto msg_base
        call    puts                            # chama puts: escreve a pergunta na tela
        call    getc                            # chama getc: espera uma tecla (ja convertida para maiuscula) em a0
        li      t0, 'H'                         # coloca o codigo de 'H' em t0
        beq     a0, t0, p3_valida               # se a0 == 'H', pula para p3_valida
        li      t0, 'D'                         # coloca o codigo de 'D' em t0
        beq     a0, t0, p3_valida               # se a0 == 'D', pula para p3_valida
        li      t0, 'B'                         # coloca o codigo de 'B' em t0
        beq     a0, t0, p3_valida               # se a0 == 'B', pula para p3_valida
        j       p3_base                         # nenhuma das tres: pula para p3_base (repete a pergunta)

p3_valida:                                      # rotulo: chegou aqui com H, D ou B em a0
        mv      s3, a0                          # copia a tecla para s3 (s3 = base escolhida)
        call    putc                            # chama putc: escreve a tecla na tela (eco)
p3_fim:                                         # rotulo: ponto comum, com ou sem a pergunta 3
        la      t0, base                        # coloca em t0 o endereco da variavel "base"
        sw      s3, 0(t0)                       # escreve s3 (4 bytes) em t0+0: salva a base

#---------------------------------------------------------------------
#   L = linhas por bloco: 1, ou 3 (binario 16 bits), ou 4 (binario 32)
#---------------------------------------------------------------------
        li      s4, 1                           # coloca 1 em s4 (valor padrao: 1 linha por bloco)
        li      t0, 'B'                         # coloca o codigo de 'B' em t0
        bne     s3, t0, l_definido              # se s3 != 'B' (nao e binario), pula para l_definido com L = 1
        li      s4, 3                           # coloca 3 em s4 (binario de 16 bits ocupa 3 linhas)
        li      t0, 3                           # coloca 3 em t0 (codigo do agrupamento 32 bits)
        bne     s2, t0, l_definido              # se s2 != 3 (nao e 32 bits), pula para l_definido com L = 3
        li      s4, 4                           # coloca 4 em s4 (binario de 32 bits ocupa 4 linhas)
l_definido:                                     # rotulo: daqui em diante s4 = L

#---------------------------------------------------------------------
#   Fase 2: exibicao e navegacao
#---------------------------------------------------------------------
        li      s5, LINHA_DADOS                 # coloca 3 em s5 (o primeiro bloco vai na linha 3)

exibir:                                         # rotulo: mostra o bloco cujo endereco esta em s0
        mv      a0, s0                          # copia s0 para a0 (argumento 1: endereco do bloco)
        mv      a1, s5                          # copia s5 para a1 (argumento 2: linha da tela)
        call    exibir_bloco                    # chama exibir_bloco: escreve o bloco na tela
        add     s5, s5, s4                      # faz s5 = s5 + s4 (proxima linha livre = linha + L)
        la      t0, linha                       # coloca em t0 o endereco da variavel "linha"
        sw      s5, 0(t0)                       # escreve s5 em t0+0: salva a proxima linha livre
        la      t0, endereco                    # coloca em t0 o endereco da variavel "endereco"
        sw      s0, 0(t0)                       # escreve s0 em t0+0: salva o endereco do bloco exibido

navegar:                                        # rotulo: espera uma tecla de navegacao
        call    getc                            # chama getc: espera uma tecla em a0 (se for Q, encerra)
        li      t0, 'S'                         # coloca o codigo de 'S' em t0
        beq     a0, t0, nav_seguinte            # se a0 == 'S', pula para nav_seguinte
        li      t0, 'W'                         # coloca o codigo de 'W' em t0
        beq     a0, t0, nav_anterior            # se a0 == 'W', pula para nav_anterior
        j       navegar                         # qualquer outra tecla: pula para navegar (ignora a tecla)

nav_seguinte:                                   # rotulo: tratamento da tecla S
        addi    t1, s0, 16                      # faz t1 = s0 + 16 (endereco do proximo bloco)
        li      t0, ULTIMO_BLOCO                # coloca 0x87FFFFF0 em t0
        bltu    t0, t1, navegar                 # se t0 < t1 sem sinal (passaria do fim da RAM), pula para navegar: ignora
        j       nav_cabe                        # dentro da RAM: pula para nav_cabe (falta ver se cabe na tela)

nav_anterior:                                   # rotulo: tratamento da tecla W
        addi    t1, s0, -16                     # faz t1 = s0 - 16 (endereco do bloco anterior)
        li      t0, RAM_INICIO                  # coloca 0x80000000 em t0
        bltu    t1, t0, navegar                 # se t1 < t0 sem sinal (antes do inicio da RAM), pula para navegar: ignora

nav_cabe:                                       # rotulo: aqui t1 tem um endereco valido na RAM
        add     t2, s5, s4                      # faz t2 = s5 + s4 (linha onde o novo bloco terminaria)
        li      t0, LINHAS                      # coloca 15 em t0
        bltu    t0, t2, navegar                 # se 15 < t2 (nao cabe na tela), pula para navegar: ignora
        mv      s0, t1                          # copia t1 para s0 (o novo bloco passa a ser o atual)
        j       exibir                          # pula para exibir (mostra o novo bloco)

#---------------------------------------------------------------------
#   Fim do programa (Q em qualquer momento salta para ca)
#---------------------------------------------------------------------
fim:                                            # rotulo: destino da tecla Q
        ebreak                                  # para a execucao e devolve o controle ao depurador (gdb)
fim_laco:                                       # rotulo: seguranca, caso a execucao continue depois do ebreak
        j       fim_laco                        # pula para si mesmo: fica parado aqui para sempre


#=====================================================================
#   putc(a0): espera a tela ficar pronta e envia o byte a0
#   Altera: t0, t1
#=====================================================================
putc:                                           # rotulo: inicio da sub-rotina putc
        li      t0, TELA                        # coloca 0x06001000 (endereco da tela) em t0
putc_espera:                                    # rotulo: laco de espera (polling)
        lw      t1, 4(t0)                       # le 4 bytes do endereco t0+4 (registrador STATUS da tela) e poe em t1
        andi    t1, t1, 1                       # faz t1 = t1 AND 1: fica so com o bit 0 (1 = tela pronta)
        beqz    t1, putc_espera                 # se t1 == 0 (tela ocupada), pula para putc_espera: le o STATUS de novo
        sb      a0, 0(t0)                       # escreve 1 byte (o de a0) no endereco t0+0 (registrador DADO): envia o caractere
        ret                                     # volta para a instrucao seguinte ao call (pula para ra)

#=====================================================================
#   getc() -> a0: espera uma tecla, le, libera o teclado e
#   converte a-z em A-Z. Se a tecla for Q, salta para o fim.
#   Altera: t0, t1, a0
#=====================================================================
getc:                                           # rotulo: inicio da sub-rotina getc
        li      t0, TECLADO                     # coloca 0x06000000 (endereco do teclado) em t0
getc_espera:                                    # rotulo: laco de espera (polling)
        lw      t1, 4(t0)                       # le 4 bytes do endereco t0+4 (registrador STATUS do teclado) e poe em t1
        andi    t1, t1, 1                       # faz t1 = t1 AND 1: fica so com o bit 0 (1 = tem tecla)
        beqz    t1, getc_espera                 # se t1 == 0 (nenhuma tecla), pula para getc_espera: le o STATUS de novo
        lbu     a0, 0(t0)                       # le 1 byte do endereco t0+0 (registrador DADO): a0 = codigo da tecla
        sw      zero, 4(t0)                     # escreve 0 no endereco t0+4 (STATUS): libera o teclado para a proxima tecla

        li      t1, 'a'                         # coloca o codigo de 'a' em t1
        bltu    a0, t1, getc_maiuscula          # se a0 < 'a' (nao e minuscula), pula para getc_maiuscula
        li      t1, 'z'                         # coloca o codigo de 'z' em t1
        bltu    t1, a0, getc_maiuscula          # se a0 > 'z' (nao e minuscula), pula para getc_maiuscula
        addi    a0, a0, -32                     # subtrai 32 de a0: transforma minuscula em maiuscula ('a' - 32 = 'A')
getc_maiuscula:                                 # rotulo: aqui a0 ja esta em maiuscula
        li      t1, 'Q'                         # coloca o codigo de 'Q' em t1
        beq     a0, t1, fim                     # se a0 == 'Q', pula para fim: encerra o programa
        ret                                     # volta para quem chamou, com a tecla em a0

#=====================================================================
#   gotoxy(a0 = coluna, a1 = linha): envia ESC, '0', coluna, linha
#=====================================================================
gotoxy:                                         # rotulo: inicio da sub-rotina gotoxy
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta (os calls abaixo mudam ra)
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        sw      s1, 4(sp)                       # escreve s1 em sp+4: guarda o valor antigo de s1
        mv      s0, a0                          # copia a0 para s0 (s0 = coluna)
        mv      s1, a1                          # copia a1 para s1 (s1 = linha)
        li      a0, ESC                         # coloca 0x1B (ESC) em a0
        call    putc                            # chama putc: envia o ESC para a tela
        li      a0, '0'                         # coloca o codigo de '0' em a0 (comando "posicionar cursor")
        call    putc                            # chama putc: envia o '0'
        mv      a0, s0                          # copia s0 para a0 (a coluna)
        call    putc                            # chama putc: envia a coluna
        mv      a0, s1                          # copia s1 para a0 (a linha)
        call    putc                            # chama putc: envia a linha
        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        lw      s1, 4(sp)                       # le de sp+4 para s1: devolve o valor antigo de s1
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou (pula para ra)

#=====================================================================
#   puts(a0 = endereco do string terminado em \0)
#=====================================================================
puts:                                           # rotulo: inicio da sub-rotina puts
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        mv      s0, a0                          # copia a0 para s0 (s0 = endereco do caractere atual do texto)
puts_laco:                                      # rotulo: escreve um caractere por volta
        lbu     a0, 0(s0)                       # le 1 byte do endereco s0 para a0 (o caractere atual)
        beqz    a0, puts_fim                    # se a0 == 0 (chegou no \0, fim do texto), pula para puts_fim
        call    putc                            # chama putc: escreve o caractere na tela
        addi    s0, s0, 1                       # soma 1 em s0: aponta para o proximo caractere
        j       puts_laco                       # pula para puts_laco (repete)
puts_fim:                                       # rotulo: saida da sub-rotina
        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou

#=====================================================================
#   limpar_linha(a0 = linha): gotoxy(0, linha), 60 espacos,
#   e gotoxy(0, linha) de novo
#=====================================================================
limpar_linha:                                   # rotulo: inicio da sub-rotina limpar_linha
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        sw      s1, 4(sp)                       # escreve s1 em sp+4: guarda o valor antigo de s1
        mv      s0, a0                          # copia a0 para s0 (s0 = linha a limpar)
        li      a0, 0                           # coloca 0 em a0 (coluna 0)
        mv      a1, s0                          # copia s0 para a1 (linha a limpar)
        call    gotoxy                          # chama gotoxy: cursor vai para (coluna 0, linha s0)
        li      s1, COLUNAS                     # coloca 60 em s1 (s1 = quantos espacos faltam escrever)
limpar_laco:                                    # rotulo: escreve um espaco por volta
        li      a0, ' '                         # coloca o codigo do espaco (0x20) em a0
        call    putc                            # chama putc: escreve o espaco
        addi    s1, s1, -1                      # subtrai 1 de s1 (falta um espaco a menos)
        bnez    s1, limpar_laco                 # se s1 != 0 (ainda faltam espacos), pula para limpar_laco
        li      a0, 0                           # coloca 0 em a0 (coluna 0)
        mv      a1, s0                          # copia s0 para a1 (a mesma linha)
        call    gotoxy                          # chama gotoxy: cursor volta para o inicio da linha
        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        lw      s1, 4(sp)                       # le de sp+4 para s1: devolve o valor antigo de s1
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou

#=====================================================================
#   digito_hex(a0 = caractere, ja em maiuscula) -> a0
#   '0'-'9' -> 0-9, 'A'-'F' -> 10-15, outro -> -1
#=====================================================================
digito_hex:                                     # rotulo: inicio da sub-rotina digito_hex
        li      t0, '0'                         # coloca o codigo de '0' em t0
        bltu    a0, t0, dh_invalido             # se a0 < '0', pula para dh_invalido
        li      t0, '9'                         # coloca o codigo de '9' em t0
        bgeu    t0, a0, dh_numero               # se '9' >= a0 (e ja sabemos que a0 >= '0'), pula para dh_numero
        li      t0, 'A'                         # coloca o codigo de 'A' em t0
        bltu    a0, t0, dh_invalido             # se a0 < 'A' (entre '9' e 'A'), pula para dh_invalido
        li      t0, 'F'                         # coloca o codigo de 'F' em t0
        bltu    t0, a0, dh_invalido             # se a0 > 'F', pula para dh_invalido
        addi    a0, a0, -('A' - 10)             # subtrai 55 de a0: 'A'..'F' viram 10..15
        ret                                     # volta para quem chamou, com o valor em a0
dh_numero:                                      # rotulo: caso '0'..'9'
        addi    a0, a0, -'0'                    # subtrai '0' (48) de a0: '0'..'9' viram 0..9
        ret                                     # volta para quem chamou, com o valor em a0
dh_invalido:                                    # rotulo: caso o caractere nao seja hexadecimal
        li      a0, -1                          # coloca -1 em a0 (sinal de "invalido")
        ret                                     # volta para quem chamou

#=====================================================================
#   ler_valor(a0 = endereco, a1 = n bytes) -> a0
#   Monta o valor little-endian byte a byte com lbu
#   (funciona em qualquer endereco, sem problema de alinhamento)
#=====================================================================
ler_valor:                                      # rotulo: inicio da sub-rotina ler_valor
        li      t0, 0                           # coloca 0 em t0 (t0 = valor sendo montado)
        add     t1, a0, a1                      # faz t1 = a0 + a1 (endereco logo depois do ultimo byte)
lv_laco:                                        # rotulo: trata um byte por volta, do ultimo para o primeiro
        addi    t1, t1, -1                      # subtrai 1 de t1: aponta para o byte anterior
        lbu     t2, 0(t1)                       # le 1 byte do endereco t1 para t2
        slli    t0, t0, 8                       # desloca t0 8 bits para a esquerda (abre espaco para um byte)
        or      t0, t0, t2                      # faz t0 = t0 OR t2: encaixa o byte nos 8 bits da direita
        bne     t1, a0, lv_laco                 # se t1 != a0 (ainda nao leu o primeiro byte), pula para lv_laco
        mv      a0, t0                          # copia t0 para a0 (valor de retorno)
        ret                                     # volta para quem chamou

#=====================================================================
#   imprime_hex(a0 = valor, a1 = n digitos)
#=====================================================================
imprime_hex:                                    # rotulo: inicio da sub-rotina imprime_hex
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        sw      s1, 4(sp)                       # escreve s1 em sp+4: guarda o valor antigo de s1
        mv      s0, a0                          # copia a0 para s0 (s0 = valor a imprimir)
        addi    s1, a1, -1                      # faz s1 = a1 - 1 (s1 = indice do digito mais a esquerda)
ih_laco:                                        # rotulo: escreve um digito por volta, da esquerda para a direita
        slli    t0, s1, 2                       # faz t0 = s1 * 4 (quantos bits deslocar para chegar no digito s1)
        srl     t0, s0, t0                      # desloca s0 t0 bits para a direita, resultado em t0: o digito fica nos 4 bits da direita
        andi    t0, t0, 0xF                     # faz t0 = t0 AND 0xF: fica so com esses 4 bits (0 a 15)
        la      t1, tabela_hex                  # coloca em t1 o endereco do texto "0123456789ABCDEF"
        add     t1, t1, t0                      # faz t1 = t1 + t0: aponta para o caractere do digito
        lbu     a0, 0(t1)                       # le 1 byte de t1 para a0 (o caractere '0'..'9' ou 'A'..'F')
        call    putc                            # chama putc: escreve o caractere
        addi    s1, s1, -1                      # subtrai 1 de s1 (proximo digito, mais a direita)
        bgez    s1, ih_laco                     # se s1 >= 0 (ainda tem digito), pula para ih_laco
        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        lw      s1, 4(sp)                       # le de sp+4 para s1: devolve o valor antigo de s1
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou

#=====================================================================
#   imprime_bin(a0 = valor, a1 = n digitos)
#=====================================================================
imprime_bin:                                    # rotulo: inicio da sub-rotina imprime_bin
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        sw      s1, 4(sp)                       # escreve s1 em sp+4: guarda o valor antigo de s1
        mv      s0, a0                          # copia a0 para s0 (s0 = valor a imprimir)
        addi    s1, a1, -1                      # faz s1 = a1 - 1 (s1 = indice do bit mais a esquerda)
ib_laco:                                        # rotulo: escreve um bit por volta, da esquerda para a direita
        srl     t0, s0, s1                      # desloca s0 s1 bits para a direita, resultado em t0: o bit s1 vai para a posicao 0
        andi    t0, t0, 1                       # faz t0 = t0 AND 1: fica so com esse bit (0 ou 1)
        addi    a0, t0, '0'                     # faz a0 = t0 + '0': 0 vira o caractere '0', 1 vira '1'
        call    putc                            # chama putc: escreve o caractere
        addi    s1, s1, -1                      # subtrai 1 de s1 (proximo bit, mais a direita)
        bgez    s1, ib_laco                     # se s1 >= 0 (ainda tem bit), pula para ib_laco
        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        lw      s1, 4(sp)                       # le de sp+4 para s1: devolve o valor antigo de s1
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou

#=====================================================================
#   imprime_dec(a0 = valor, a1 = n digitos): decimal sem sinal,
#   largura fixa (repetir n vezes ja gera os zeros a esquerda)
#=====================================================================
imprime_dec:                                    # rotulo: inicio da sub-rotina imprime_dec
        addi    sp, sp, -16                     # subtrai 16 de sp: reserva 16 bytes na pilha
        sw      ra, 12(sp)                      # escreve ra em sp+12: guarda o ponto de volta
        sw      s0, 8(sp)                       # escreve s0 em sp+8: guarda o valor antigo de s0
        sw      s1, 4(sp)                       # escreve s1 em sp+4: guarda o valor antigo de s1
        sw      s2, 0(sp)                       # escreve s2 em sp+0: guarda o valor antigo de s2
        mv      s0, a0                          # copia a0 para s0 (s0 = valor a imprimir)
        mv      s1, a1                          # copia a1 para s1 (s1 = quantidade de digitos)
        la      s2, buffer_dec                  # coloca em s2 o endereco do inicio de buffer_dec
        add     t1, s2, s1                      # faz t1 = s2 + s1 (logo depois da ultima posicao: vamos preencher de tras para frente)
        li      t2, 10                          # coloca 10 em t2 (o divisor)
id_laco:                                        # rotulo: gera um digito por volta, do ultimo para o primeiro
        addi    t1, t1, -1                      # subtrai 1 de t1: aponta para a posicao anterior do buffer
        remu    t0, s0, t2                      # faz t0 = s0 % 10 sem sinal (o digito das unidades)
        addi    t0, t0, '0'                     # soma '0' em t0: transforma o numero 0..9 no caractere '0'..'9'
        sb      t0, 0(t1)                       # escreve 1 byte (t0) no endereco t1: guarda o digito no buffer
        divu    s0, s0, t2                      # faz s0 = s0 / 10 sem sinal (tira o digito das unidades)
        bne     t1, s2, id_laco                 # se t1 != s2 (ainda nao chegou no inicio do buffer), pula para id_laco

        li      s0, 0                           # coloca 0 em s0 (agora s0 = indice do caractere a imprimir)
id_imprime:                                     # rotulo: escreve um caractere do buffer por volta
        add     t0, s2, s0                      # faz t0 = s2 + s0 (endereco do caractere s0 no buffer)
        lbu     a0, 0(t0)                       # le 1 byte de t0 para a0 (o caractere)
        call    putc                            # chama putc: escreve o caractere
        addi    s0, s0, 1                       # soma 1 em s0 (proximo caractere)
        blt     s0, s1, id_imprime              # se s0 < s1 (ainda nao escreveu os n), pula para id_imprime

        lw      ra, 12(sp)                      # le de sp+12 para ra: recupera o ponto de volta
        lw      s0, 8(sp)                       # le de sp+8 para s0: devolve o valor antigo de s0
        lw      s1, 4(sp)                       # le de sp+4 para s1: devolve o valor antigo de s1
        lw      s2, 0(sp)                       # le de sp+0 para s2: devolve o valor antigo de s2
        addi    sp, sp, 16                      # soma 16 em sp: libera os 16 bytes da pilha
        ret                                     # volta para quem chamou

#=====================================================================
#   exibir_bloco(a0 = endereco, a1 = linha)
#   Escreve "EEEEEEEE G G ... G" conforme agrupamento e base.
#   Em binario, quebra o bloco em varias linhas; as seguintes
#   comecam com 9 espacos (8 + o separador do grupo).
#
#     s0 = endereco do bloco     s4 = deslocamento (bytes) no bloco
#     s1 = linha atual           s5 = bytes por grupo (2 ou 4)
#     s2 = agrupamento           s6 = grupos por linha
#     s3 = base                  s7 = grupos ja escritos na linha
#=====================================================================
exibir_bloco:                                   # rotulo: inicio da sub-rotina exibir_bloco
        addi    sp, sp, -48                     # subtrai 48 de sp: reserva 48 bytes na pilha (para 9 registradores)
        sw      ra, 44(sp)                      # escreve ra em sp+44: guarda o ponto de volta
        sw      s0, 40(sp)                      # escreve s0 em sp+40: guarda o valor antigo de s0
        sw      s1, 36(sp)                      # escreve s1 em sp+36: guarda o valor antigo de s1
        sw      s2, 32(sp)                      # escreve s2 em sp+32: guarda o valor antigo de s2
        sw      s3, 28(sp)                      # escreve s3 em sp+28: guarda o valor antigo de s3
        sw      s4, 24(sp)                      # escreve s4 em sp+24: guarda o valor antigo de s4
        sw      s5, 20(sp)                      # escreve s5 em sp+20: guarda o valor antigo de s5
        sw      s6, 16(sp)                      # escreve s6 em sp+16: guarda o valor antigo de s6
        sw      s7, 12(sp)                      # escreve s7 em sp+12: guarda o valor antigo de s7

        mv      s0, a0                          # copia a0 para s0 (s0 = endereco do bloco)
        mv      s1, a1                          # copia a1 para s1 (s1 = linha da tela)
        li      a0, 0                           # coloca 0 em a0 (coluna 0)
        mv      a1, s1                          # copia s1 para a1 (linha s1)
        call    gotoxy                          # chama gotoxy: cursor vai para o inicio da linha

        mv      a0, s0                          # copia s0 para a0 (valor a imprimir: o endereco do bloco)
        li      a1, 8                           # coloca 8 em a1 (8 digitos hexadecimais)
        call    imprime_hex                     # chama imprime_hex: escreve EEEEEEEE

        la      t0, agrupamento                 # coloca em t0 o endereco da variavel "agrupamento"
        lw      s2, 0(t0)                       # le 4 bytes de t0 para s2 (s2 = 1, 2 ou 3)
        la      t0, base                        # coloca em t0 o endereco da variavel "base"
        lw      s3, 0(t0)                       # le 4 bytes de t0 para s3 (s3 = 'H', 'D', 'B' ou 0)

        li      t0, 1                           # coloca 1 em t0 (codigo do ASCII)
        bne     s2, t0, eb_numerico             # se s2 != 1 (nao e ASCII), pula para eb_numerico

        #---- ASCII: 16 caracteres ----
        li      s4, 0                           # coloca 0 em s4 (s4 = indice do byte dentro do bloco)
eb_ascii_laco:                                  # rotulo: trata um byte por volta
        li      a0, ' '                         # coloca o codigo do espaco em a0
        call    putc                            # chama putc: escreve o espaco separador
        add     t0, s0, s4                      # faz t0 = s0 + s4 (endereco do byte s4 do bloco)
        lbu     a0, 0(t0)                       # le 1 byte de t0 para a0
        li      t0, 0x20                        # coloca 0x20 (primeiro caractere imprimivel) em t0
        bltu    a0, t0, eb_virgula              # se a0 < 0x20 (caractere de controle), pula para eb_virgula
        li      t0, 0x7E                        # coloca 0x7E (ultimo caractere imprimivel) em t0
        bltu    t0, a0, eb_virgula              # se a0 > 0x7E, pula para eb_virgula
        j       eb_ascii_escreve                # e imprimivel: pula para eb_ascii_escreve com o proprio byte em a0
eb_virgula:                                     # rotulo: byte nao imprimivel
        li      a0, ','                         # coloca o codigo da virgula em a0 (substitui o byte)
eb_ascii_escreve:                               # rotulo: escreve o caractere que esta em a0
        call    putc                            # chama putc: escreve o caractere
        addi    s4, s4, 1                       # soma 1 em s4 (proximo byte)
        li      t0, 16                          # coloca 16 em t0 (tamanho do bloco)
        blt     s4, t0, eb_ascii_laco           # se s4 < 16 (ainda tem byte), pula para eb_ascii_laco
        j       eb_fim                          # terminou os 16 bytes: pula para eb_fim

        #---- 16 ou 32 bits ----
eb_numerico:                                    # rotulo: agrupamento de 16 ou 32 bits
        li      s5, 2                           # coloca 2 em s5 (supoe 16 bits = 2 bytes por grupo)
        li      t0, 2                           # coloca 2 em t0 (codigo de 16 bits)
        beq     s2, t0, eb_tam_ok               # se s2 == 2 (16 bits), pula para eb_tam_ok com s5 = 2
        li      s5, 4                           # coloca 4 em s5 (32 bits = 4 bytes por grupo)
eb_tam_ok:                                      # rotulo: aqui s5 = bytes por grupo
        li      t0, 16                          # coloca 16 em t0 (bytes por bloco)
        divu    s6, t0, s5                      # faz s6 = 16 / s5 (8 grupos de 16 bits ou 4 de 32 bits por linha)
        li      t0, 'B'                         # coloca o codigo de 'B' em t0
        bne     s3, t0, eb_gpl_ok               # se s3 != 'B' (nao e binario), pula para eb_gpl_ok: s6 ja esta certo
        li      s6, 3                           # coloca 3 em s6 (binario 16 bits: 3 grupos por linha)
        li      t0, 4                           # coloca 4 em t0
        bne     s5, t0, eb_gpl_ok               # se s5 != 4 (e 16 bits), pula para eb_gpl_ok com s6 = 3
        li      s6, 1                           # coloca 1 em s6 (binario 32 bits: 1 grupo por linha)
eb_gpl_ok:                                      # rotulo: aqui s6 = grupos por linha
        li      s4, 0                           # coloca 0 em s4 (s4 = deslocamento em bytes dentro do bloco)
        li      s7, 0                           # coloca 0 em s7 (s7 = grupos ja escritos na linha atual)

eb_grupo:                                       # rotulo: escreve um grupo por volta
        bne     s7, s6, eb_mesma_linha          # se s7 != s6 (a linha ainda tem espaco), pula para eb_mesma_linha
        addi    s1, s1, 1                       # soma 1 em s1: passa para a linha de baixo (so acontece em binario)
        li      a0, 0                           # coloca 0 em a0 (coluna 0)
        mv      a1, s1                          # copia s1 para a1 (a nova linha)
        call    gotoxy                          # chama gotoxy: cursor vai para o inicio da nova linha
        la      a0, oito_espacos                # coloca em a0 o endereco do texto com 8 espacos
        call    puts                            # chama puts: escreve os 8 espacos (o 9o vem do separador)
        li      s7, 0                           # coloca 0 em s7 (linha nova, nenhum grupo nela ainda)
eb_mesma_linha:                                 # rotulo: escreve o grupo na linha atual
        li      a0, ' '                         # coloca o codigo do espaco em a0
        call    putc                            # chama putc: escreve o espaco separador
        add     a0, s0, s4                      # faz a0 = s0 + s4 (endereco do primeiro byte do grupo)
        mv      a1, s5                          # copia s5 para a1 (quantos bytes tem o grupo)
        call    ler_valor                       # chama ler_valor: a0 = valor do grupo montado em little-endian

        li      t0, 'H'                         # coloca o codigo de 'H' em t0
        beq     s3, t0, eb_hex                  # se s3 == 'H', pula para eb_hex
        li      t0, 'D'                         # coloca o codigo de 'D' em t0
        beq     s3, t0, eb_dec                  # se s3 == 'D', pula para eb_dec
        slli    a1, s5, 3                       # faz a1 = s5 * 8 (binario: 16 ou 32 digitos)
        call    imprime_bin                     # chama imprime_bin: escreve o valor em binario
        j       eb_proximo                      # pula para eb_proximo
eb_hex:                                         # rotulo: caso hexadecimal
        slli    a1, s5, 1                       # faz a1 = s5 * 2 (hex: 4 ou 8 digitos)
        call    imprime_hex                     # chama imprime_hex: escreve o valor em hex
        j       eb_proximo                      # pula para eb_proximo
eb_dec:                                         # rotulo: caso decimal
        li      a1, 5                           # coloca 5 em a1 (decimal 16 bits: 5 digitos)
        li      t0, 2                           # coloca 2 em t0
        beq     s5, t0, eb_dec_ok               # se s5 == 2 (16 bits), pula para eb_dec_ok com a1 = 5
        li      a1, 10                          # coloca 10 em a1 (decimal 32 bits: 10 digitos)
eb_dec_ok:                                      # rotulo: aqui a1 = quantidade de digitos
        call    imprime_dec                     # chama imprime_dec: escreve o valor em decimal

eb_proximo:                                     # rotulo: avanca para o proximo grupo
        addi    s7, s7, 1                       # soma 1 em s7 (mais um grupo escrito nesta linha)
        add     s4, s4, s5                      # faz s4 = s4 + s5 (avanca o deslocamento pelo tamanho do grupo)
        li      t0, 16                          # coloca 16 em t0
        blt     s4, t0, eb_grupo                # se s4 < 16 (ainda tem grupo no bloco), pula para eb_grupo

eb_fim:                                         # rotulo: saida da sub-rotina
        lw      ra, 44(sp)                      # le de sp+44 para ra: recupera o ponto de volta
        lw      s0, 40(sp)                      # le de sp+40 para s0: devolve o valor antigo de s0
        lw      s1, 36(sp)                      # le de sp+36 para s1: devolve o valor antigo de s1
        lw      s2, 32(sp)                      # le de sp+32 para s2: devolve o valor antigo de s2
        lw      s3, 28(sp)                      # le de sp+28 para s3: devolve o valor antigo de s3
        lw      s4, 24(sp)                      # le de sp+24 para s4: devolve o valor antigo de s4
        lw      s5, 20(sp)                      # le de sp+20 para s5: devolve o valor antigo de s5
        lw      s6, 16(sp)                      # le de sp+16 para s6: devolve o valor antigo de s6
        lw      s7, 12(sp)                      # le de sp+12 para s7: devolve o valor antigo de s7
        addi    sp, sp, 48                      # soma 48 em sp: libera os 48 bytes da pilha
        ret                                     # volta para quem chamou


#=====================================================================
#   Dados
#=====================================================================
        .section .data                          # avisa o montador: o que vem a seguir sao dados (variaveis e textos)

endereco:       .word   0                       # reserva 4 bytes com valor 0: endereco do ultimo bloco exibido
agrupamento:    .word   0                       # reserva 4 bytes com valor 0: 1 = ASCII, 2 = 16 bits, 3 = 32 bits
base:           .word   0                       # reserva 4 bytes com valor 0: 'H', 'D', 'B' ou 0 (ASCII)
linha:          .word   0                       # reserva 4 bytes com valor 0: proxima linha livre da tela

tabela_hex:     .ascii  "0123456789ABCDEF"      # grava os 16 caracteres (sem \0 no fim): o caractere de cada digito hex
msg_endereco:   .asciz  "Digite o endereco inicial em hexadecimal: "     # grava o texto da pergunta 1 e um \0 no fim
msg_agrupamento:.asciz  "Agrupamento [1] ASCII [2] 16 bits [3] 32 bits: " # grava o texto da pergunta 2 e um \0 no fim
msg_base:       .asciz  "Base [H] hexadecimal [D] decimal [B] binario: "  # grava o texto da pergunta 3 e um \0 no fim
oito_espacos:   .asciz  "        "                                        # grava 8 espacos e um \0: recuo das linhas extras do binario
buffer_dec:     .space  12                      # reserva 12 bytes livres para montar o numero decimal

        .balign 16                              # pula bytes ate o proximo endereco multiplo de 16 (alinha a pilha)
pilha:          .space  1024                    # reserva 1024 bytes livres para a pilha
pilha_topo:                                     # rotulo: endereco logo depois da pilha (sp comeca aqui e desce)
