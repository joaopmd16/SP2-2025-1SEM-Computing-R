# Carregar biblioteca
library(readxl)

# Importar base
dados <- read_excel("Base_roubo_de_cargas_2024.xlsx")

# ======================
# a) Gráfico de Setores (Tipo de Carga - Top 6)
# ======================
top_cargas <- sort(table(dados$`Tipo de Carga`), decreasing = TRUE)[1:6]
pie(top_cargas,
    labels = names(top_cargas),
    col = rainbow(6),
    main = "Distribuição dos Tipos de Carga (Top 6)")
legend("topright", legend = names(top_cargas), fill = rainbow(6), title = "Tipo de Carga")

# ======================
# b) Gráfico de Barras (Ranking Estadual)
# ======================
ranking_freq <- table(dados$`Ranking Estadual`)
barplot(ranking_freq,
        col = "skyblue",
        main = "Frequência por Ranking Estadual",
        xlab = "Ranking",
        ylab = "Frequência")

# ======================
# c) Histograma (% Prejuízo)
# ======================
hist(dados$`% Prejuízo`,
     col = "lightgreen",
     main = "Distribuição de % de Prejuízo",
     xlab = "% Prejuízo",
     ylab = "Frequência")

# ======================
# d) Boxplot (% Prejuízo x Nível de Risco)
# ======================
boxplot(dados$`% Prejuízo` ~ dados$`Nível de Risco`,
        col = "orange",
        main = "% Prejuízo por Nível de Risco",
        xlab = "Nível de Risco",
        ylab = "% Prejuízo")

# ======================
# e) Insights com #
# ======================
# A maioria das cargas sinistradas pertence às categorias Diversos e Alimentício.
# Rankings 1 a 3 (SP, RJ, MG) concentram a maior parte dos sinistros.
# A distribuição de % Prejuízo mostra concentração abaixo de 20%.
# O boxplot indica que categorias com maior risco apresentam valores mais elevados de prejuízo.
# Os estados com ranking elevado têm prejuízo mais disperso que os de menor ranking.
