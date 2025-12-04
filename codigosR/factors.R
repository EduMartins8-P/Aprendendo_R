tabela <- read.csv("tabela.csv", header = TRUE)

tabela$Campeonato <- factor(
  tabela$Campeonato,
  levels = c("rebaixamento", "nada", "sulAmericana", "libertadores"),
  ordered = TRUE
)

barplot(tabela[tabela$Campeonato == "libertadores", "Pontos"])

typeof(tabela$Campeonato)
str(tabela$Campeonato)
