algoritmo "Quiz Master"

var
jogador: caractere
resposta: inteiro
pontos: inteiro
perguntas: vetor[1..3] de caractere
gabarito: vetor[1..3] de inteiro
i: inteiro

funcao classificar(pontuacao: inteiro): caractere
inicio

    se pontuacao = 30 entao

        retorne "Mestre da logica"

    senao

        se pontuacao >= 20 entao

            retorne "Explorador avancado"

        senao

            retorne "Aprendiz de logica"

        fimse

    fimse

fimfuncao

inicio

    pontos <- 0

    perguntas[1] <- "Qual estrutura repete instrucoes?"
    perguntas[2] <- "Qual estrutura armazena varios valores?"
    perguntas[3] <- "Qual recurso organiza responsabilidades?"

    gabarito[1] <- 2
    gabarito[2] <- 3
    gabarito[3] <- 1

    escreval("=== QUIZ MASTER ===")

    escreva("Nome do jogador: ")
    leia(jogador)

    escreval("Bem-vindo, ", jogador, "!")

    para i de 1 ate 3 faca

        escreval("")
        escreval("Pergunta ", i)

        escreval(perguntas[i])

        escreval("1 - Procedimentos e funcoes")
        escreval("2 - Laco de repeticao")
        escreval("3 - Vetor")

        escreva("Sua resposta: ")
        leia(resposta)

        se resposta = gabarito[i] entao

            pontos <- pontos + 10

            escreval("Resposta correta!")

        senao

            escreval("Resposta incorreta!")

        fimse

    fimpara

    escreval("")
    escreval("=== RESULTADO FINAL ===")

    escreval("Jogador: ", jogador)
    escreval("Pontuacao: ", pontos)
    escreval("Classificacao: ", classificar(pontos))

fimalgoritmo