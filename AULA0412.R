if(require(here) == F) install.packages("here"); require(here)
if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(readxl) == F) inistall.packages("readxl"); require(readxl)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)

if(require(ggcorrplot) == F) install.packages("ggcorrplot"); require(ggcorrplot)


dias <- function(nascimento){
  a = difftime(Sys.Date(), nascimento, units = "secs" )
  a = as.numeric(a)
  paste("Você já viveu ", round(a), "dias! Parabéns.")
}

dias(nascimento = "2002-05-10")


setwd(here("dados"))

cand <- read_xlsx("consulta_cand_2022_RS.xlsx")

gen <- cand |> group_by(DS_GENERO) |>
  summarise(n = n())

ggplot(gen, aes(x = DS_GENERO, y = n)) +
  geom_col(width = .6) +
  theme_bw() +
  coord_flip() +
  geom_text(aes(label = n),
            hjust = -.2) +
  scale_y_continuous(expand = expansion(mult = c(.1, .3)))


fazer_grafico <- function(banco, variavel){
  gen <- banco |> group_by({{variavel}}) |>
    summarise(n = n())
  
  ggplot(gen, aes(x = {{variavel}}, y = n)) +
    geom_col(width = .6) +
    theme_bw() +
    coord_flip() +
    geom_text(aes(label = n),
              hjust = -.2) +
    scale_y_continuous(expand = expansion(mult = c(.1, .3)))
}

fazer_grafico(banco = cand, variavel = DS_GENERO)

glimpse(cand)

fazer_grafico(cand, DS_GRAU_INSTRUCAO)



protein_data <- read.csv("https://raw.githubusercontent.com/jgscott/STA380/master/data/protein.csv")

protein_data <- protein_data |> 
  mutate_if(is.numeric, scale)

head(protein_data)

protein_data <- protein_data |> 
  column_to_rownames(var = "country")

b <- cor(protein_data)
ggcorrplot(b)  