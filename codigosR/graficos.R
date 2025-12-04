tabela <- read.csv("tabela.csv", header = TRUE)
head(tabela, 20)

#em barras
barplot(tabela$Ultimas5)
UltimasRodadas <- table(tabela$Ultimas5)
barplot(UltimasRodadas)
plot(UltimasRodadas)

#histogramas
hist(tabela$Pontos,
     xlab = "PONTOS",
     ylab = "FREQUÊNCIA",
     main = "Histograma de pontos")

hist(tabela$Vitorias,
     xlab = "VITORIAS",
     ylab = "FREQUÊNCIA",
     main = "Histograma de pontos")

par(mfrow = c(4, 1))

hist(tabela$Pontos[tabela$Posicao %in% 1:6],
     xlim = c(0, 70),
     breaks = 20,
     main = "libertadores",
     xlab = "",
     col = "red")

hist(tabela$Pontos[tabela$Posicao %in% 7:12],
     xlim = c(0, 70),
     breaks = 20,
     main = "Sul americana",
     xlab = "",
     col = "red")

hist(tabela$Pontos[tabela$Posicao %in% 13:16],
     xlim = c(0, 70),
     breaks = 20,
     main = "nada",
     xlab = "",
     col = "red")

hist(tabela$Pontos[tabela$Posicao %in% 17:20],
     xlim = c(0, 70),
     breaks = 20,
     main = "rebaixamento",
     xlab = "",
     col = "red")






