# Julia Silva Belmonte

#1

Temperaturas <- c(22, 25, 28, 27, 26, 29)
Temperaturas
Temperaturas[1]
Temperaturas[6]

#2

Vendas <- c(120, 150, 130, 170, 200)
sum(Vendas)
mean(Vendas)
max(Vendas)
min(Vendas)

#3

Nomes <-  c("Ana", "Bruno", "Carla", "Daniel", "Elisa")
Nomes [1:3]
Nomes [4]
Nomes [2]

#4

Notas <- c(7.5, 8, 6.5, 9, 8.5)
max(Notas)
mean(Notas)
min(Notas)

#5

numeros <- matrix(
  1:12,
  ncol = 4,
  nrow = 3
)
numeros
numeros [2,3]
numeros [1,]
numeros [,4]

#6

PRODUTOS <- data.frame(
  Produtos = c("Caderno", "Caneta", "Mochila", "Borracha"),
  Preços = c(15, 3, 120, 2)
)
PRODUTOS $Preços
mean(PRODUTOS$Preços)
max(PRODUTOS$Preços)
min(PRODUTOS$Preços)


