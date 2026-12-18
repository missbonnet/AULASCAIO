#Julia Silva Belmonte
#inicial

if(require(tidyverse) == F) install.packages("tidyverse"); require(tidyverse)
if(require(ggrepel) == F) install.packages("ggrepel"); require(ggrepel)
if(require(readxl) == F) install.packages("readxl"); require(readxl)
if(require(here) == F) install.packages("here"); require(here)

#1

setwd("C:\Users\2410101565\Documents\provajulia\bancoum.RDS")
#eu não consegui por aqui, mas cliquei nas opções do lado e ele importou os dados

#2

glimpse(bancodois)

bancoum <-  bancoum |>  select(pais) |> 
  left_join(bancodois, by = pais)
head(pais)

bancoum <- bancodois |> 
  left_join(bancoum)


3#

glimpse(bancoum)

#19437 entrevistas
#18 variaveis 

head(bancoum)

#Afeganistão

tail(bancoum)

#Zimbábue

unique(bancoum)

#10 países

#2

brasil <- bancoum |> 
  filter(pais == "Brasil")

#1204 ENTREVISTAS


jovens <- bancoumcerto |> 
  filter(edad <= 29)

#5799



#3





