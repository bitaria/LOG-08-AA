algoritmo "Adventure Quest"

var
   jogador: caractere
   energia: inteiro
   aescolha: inteiro
   possuiChave: logico

procedimento mostrarStatus()
inicio

   escreval("")
   escreval("=== STATUS DO PERSONAGEM ===")

   escreval("Energia: ", energia)

   se possuiChave entao

      escreval("Inventario: Chave")

   senao

      escreval("Inventario vazio")

   fimse

fimprocedimento

inicio

   energia <- 100
   possuiChave <- falso

   escreval("=== ADVENTURE QUEST ===")

   escreva("Nome do aventureiro: ")
   leia(jogador)

   escreval("Bem-vindo, ", jogador, "!")

   escreval("Voce encontrou um templo antigo!")
   escreval("Existem dois caminhos.")

   repita

      escreval("")
      escreval("1 - Explorar a biblioteca")
      escreval("2 - Explorar o tunel")

      escreva("Qual caminho deseja seguir? ")
      leia(aescolha)

      se ((aescolha <> 1) e (aescolha <> 2)) entao

         escreval("Opcao invalida. Tente novamente!")

      fimse

   ate ((aescolha = 1) ou (aescolha = 2))

   se aescolha = 1 entao

      possuiChave <- verdadeiro
      energia <- energia - 10

      escreval("Voce encontrou uma chave!")

   senao

      energia <- energia - 30

      escreval("Voce perdeu energia no tunel!")

   fimse

   mostrarStatus()

   escreval("")
   escreval("Uma ponte antiga esta diante de voce.")

   repita

      escreval("")
      escreval("1 - Descansar e seguir pelo caminho seguro")
      escreval("2 - Atravessar a ponte")

      escreva("O que deseja fazer? ")
      leia(aescolha)

      se ((aescolha <> 1) e (aescolha <> 2)) entao

         escreval("Opcao invalida. Tente novamente!")

      fimse

   ate ((aescolha = 1) ou (aescolha = 2))

   se aescolha = 1 entao

      energia <- energia + 10

      se energia > 100 entao

         energia <- 100

      fimse

   senao

      energia <- energia - 50

   fimse

   mostrarStatus()

   escreval("")
   escreval("=== RESULTADO FINAL ===")

   se ((possuiChave = verdadeiro) e (energia >= 50)) entao

      escreval(jogador, ", voce conquistou o tesouro!")

   senao

      escreval("Missao incompleta!")

   fimse

fimalgoritmo
