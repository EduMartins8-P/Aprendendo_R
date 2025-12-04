head(alunos)
getwd()
setwd("C:/Users/eduar/OneDrive/Área de Trabalho/aprendendo/R/basicos")
alunos <- read.csv("alunos.csv", header = TRUE, sep = ",")
head(alunos$Nome, 50)
plot(alunos$Nome)
View(alunos$Nome)

