tabela <- read.csv("tabela.csv", header = TRUE)

max_width <- max(nchar(tabela$Time))

for (i in 1:nrow(tabela)) {
  cat(sprintf("%-15s %3d\n", tabela$Time[i], tabela$SaldoGols[i]))
}

plot(tabela$SaldoGols)
text(x = 1:nrow(tabela), 
     y = tabela$SaldoGols, 
     labels = tabela$Time, 
     pos = 3, cex = 0.7)



tabela$FatorEntretenimento <- abs(((tabela$GolsPro + tabela$Vitorias)/(tabela$GolsContra + tabela$Derrotas)))


plot(tabela$FatorEntretenimento, 
     main = "Fator Emocao por Time", 
     xlab = "Times", 
     ylab = "Fator de Entretenimento",
     pch = 19, col = "blue")

text(x = 1:nrow(tabela), 
     y = tabela$FatorEntretenimento, 
     labels = tabela$Time, 
     pos = 3, cex = 0.7)
segments(x0 = 1:nrow(tabela), 
         y0 = 0, 
         x1 = 1:nrow(tabela), 
         y1 = tabela$FatorEntretenimento,
         lty = 2, col = "red")

plot((tabela$GolsPro + tabela$GolsContra),
     main = "Total de Gols (Feitos + Sofridos) por Time",
     xlab = "Times",
     ylab = "Total de Gols",
     pch = 19, col = "darkblue")

text(x = 1:nrow(tabela), 
     y = (tabela$GolsPro + tabela$GolsContra), 
     labels = sprintf("%s (%d)", tabela$Time, tabela$GolsPro + tabela$GolsContra), 
     pos = 3, cex = 0.7)

length(tabela$FatorEntretenimento)
head(tabela$FatorEntretenimento, 20)

plot(tabela$FatorEntretenimento.Length)
text(x = 1:nrow(tabela), 
     y = tabela$FatorEntretenimento, 
     labels = tabela$Time, 
     pos = 3, cex = 0.7,
     pch = 19, col = "darkblue")
segments(x0 = 1:nrow(tabela), 
         y0 = 0, 
         x1 = 1:nrow(tabela), 
         y1 = tabela$FatorEntretenimento,
         lty = 2, col = "red")

plot(tabela$SaldoGols, tabela$FatorEntretenimento,
     pch = 19, col = "blue",
     main = "Fator Emoção vs Saldo de Gols",
     xlab = "Saldo de Gols",
     ylab = "Fator de Entretenimento")

text(x = tabela$SaldoGols, 
     y = tabela$FatorEntretenimento, 
     labels = tabela$Time, 
     pos = 3,        
     cex = 0.7)      

segments(x0 = tabela$SaldoGols,
         y0 = 0,
         x1 = tabela$SaldoGols,
         y1 = tabela$FatorEntretenimento,
         lty = 2, col = "gray")

tabela$AtaqueQualidade <- cut(
  tabela$GolsPro,
  breaks = c(-Inf, 29, 39, 44, 54, Inf),
  labels = c("Pessimo", "Ruim", "Medio", "Bom", "Excelente"),  
  right = TRUE
)

tabela$AtaqueQualidade <- factor(
  tabela$AtaqueQualidade,
  levels = c("Pessimo", "Ruim", "Medio", "Bom", "Excelente"),
  ordered = TRUE
)
tabela[, c("Time", "GolsPro", "AtaqueQualidade")]
plot(tabela[, c("Time", "GolsPro", "AtaqueQualidade")])
plot(tabela$AtaqueQualidade)

# Garantir que a variável é factor ordenado
tabela$AtaqueQualidade <- factor(tabela$AtaqueQualidade,
                                 levels = c("Pessimo","Ruim","Medio","Bom","Excelente"),
                                 ordered = TRUE)

# Dot plot / stripchart
stripchart(tabela$GolsPro ~ tabela$AtaqueQualidade,
           vertical = TRUE,
           method = "jitter",   # espalha os pontos horizontalmente
           pch = 19,
           col = "blue",
           main = "Gols por Time e Qualidade do Ataque",
           xlab = "Qualidade do Ataque",
           ylab = "Gols Pro")

# Adiciona nomes e gols ao lado de cada ponto com leve deslocamento horizontal
set.seed(123)  # para jitter consistente
for(i in 1:nrow(tabela)){
  # jitter horizontal pequeno
  x_jit <- as.numeric(tabela$AtaqueQualidade[i]) + runif(1, -0.15, 0.15)
  text(x = x_jit,
       y = tabela$GolsPro[i],
       labels = paste(tabela$Time[i], "(", tabela$GolsPro[i], ")"),
       pos = 3, cex = 0.7)
}

plot(tabela$AtaqueQualidade, tabela$FatorEntretenimento)
plot(tabela$SaldoGols, tabela$FatorEntretenimento,
     col = "red",
     pch = 19,
     main = "eita como aprende :D",
     xlab = "saldo de gols",
     ylab = "entretenimento")

plot(tabela)
