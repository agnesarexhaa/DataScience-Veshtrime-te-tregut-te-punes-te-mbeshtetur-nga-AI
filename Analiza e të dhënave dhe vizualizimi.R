#Instalimi dhe ngarkimi i paketave
install.packages("tidyverse")
install.packages("dplyr")
install.packages("ggplot2")


library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)

#Leximi i të dhënave
ai_job_market_insights <- read_csv("C:/Users/FT TECH/Desktop/Projekti DataScience/ai_job_market_insights.csv")

View(ai_job_market_insights)

#Shikimi i të dhënave
head(ai_job_market_insights)

colnames(ai_job_market_insights)



# Ndryshimi i emrave të kolonave
colnames(ai_job_market_insights) <- c(
  "Pozita",
  "Industria",
  "Madhesia_Kompanise",
  "Vendndodhja",
  "Niveli_AI",
  "Automatizimi_Rrezikut",
  "Arsimi_Kerkuar",
  "Paga_USD",
  "Remote_Friendly",
  "Pune_Rritja_Projeksioni"  
)
View(ai_job_market_insights)

#Përmbledhje dhe analiza të thjeshta statistikore
summary(ai_job_market_insights)

table(ai_job_market_insights$Pune_Rritja_Projeksioni)

prop.table(table(ai_job_market_insights$Pune_Rritja_Projeksioni))

table(ai_job_market_insights$Pune_Rritja_Projeksioni, ai_job_market_insights$Industria)
table(ai_job_market_insights$Pune_Rritja_Projeksioni, ai_job_market_insights$Pozita)

# Llogarit pagën mesatare për secilën kategori të projeksionit të punës
ai_job_market_insights %>%
  group_by(Pune_Rritja_Projeksioni) %>%
  summarise(Paga_Mesatare = mean(Paga_USD, na.rm = TRUE))


library(ggplot2)
ggplot(ai_job_market_insights, aes(x = Paga_USD)) +
  geom_histogram()

library(ggplot2)
ggplot(ai_job_market_insights, aes(x = Paga_USD)) +
  geom_density()


library(ggplot2)
ggplot(ai_job_market_insights, aes(x = Pune_Rritja_Projeksioni, y = Paga_USD, color = Pune_Rritja_Projeksioni)) +
  geom_line() 



library(ggplot2)
ggplot(ai_job_market_insights, aes(x = factor(Pune_Rritja_Projeksioni), y = Paga_USD)) +
  geom_boxplot() 









