# Instalimi dhe ngarkimi i paketave të nevojshme 
install.packages("tidyverse")
library(tidyverse)

install.packages("magrittr")
library(magrittr)


install.packages("ggcorrplot")


library(ggcorrplot)

library(readr)

#Leximi i të dhënave
ai_job_market_insights <- read_csv("C:/Users/FT TECH/Desktop/Projekti DataScience/ai_job_market_insights.csv")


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

# Ngarkimi i paketave shtese per testim statistik dhe analiza
required_packages <- c('MASS', 'rcompanion', 'vcd', 'DescTools')
for (p in required_packages) {
  if (!require(p, character.only = TRUE)) {
    install.packages(p, dep = TRUE)
    library(p, character.only = TRUE)
  } else {
    library(p, character.only = TRUE)
  }
}

# Testi Chi-Square për të analizuar lidhjen
chisq.test(ai_job_market_insights$Pune_Rritja_Projeksioni, ai_job_market_insights$Industria)

chisq.test(ai_job_market_insights$Pune_Rritja_Projeksioni, ai_job_market_insights$Pozita)


install.packages("ggcorrplot")
library(ggcorrplot)
library(magrittr)

# Vizualizimi i korelacionit të përgjithshëm për të gjitha variablat në dataset
model.matrix(~0+., data=ai_job_market_insights) %>%
  cor(use="pairwise.complete.obs") %>%
  ggcorrplot(show.diag = FALSE, type="lower", lab=TRUE, lab_size = 2)




# Dataseti i parë:
ai_job_market_insights_1 <- data.frame( ai_job_market_insights[,2:4], ai_job_market_insights[,10])
View(ai_job_market_insights_1)

# Dataseti i dytë:
ai_job_market_insights_2 <- data.frame( ai_job_market_insights[,4:7], ai_job_market_insights[,10])
View(ai_job_market_insights_2)

# Dataseti i tretë:
ai_job_market_insights_3 <- ai_job_market_insights[, 8:10]
View(ai_job_market_insights_3)



library(ggcorrplot)
library(magrittr)

#Korrelacioni per datasetin e pare
model.matrix(~0+., data=ai_job_market_insights_1) %>%
  cor(use="pairwise.complete.obs") %>%
  ggcorrplot(show.diag = FALSE, type="lower", lab=TRUE, lab_size = 2)

#Korrelacioni per datasetin e dyte
model.matrix(~0+., data=ai_job_market_insights_2) %>%
  cor(use="pairwise.complete.obs") %>%
  ggcorrplot(show.diag = FALSE, type="lower", lab=TRUE, lab_size = 2)

#Korrelacioni per datasetin e tret
model.matrix(~0+., data=ai_job_market_insights_3) %>%
  cor(use="pairwise.complete.obs") %>%
  ggcorrplot(show.diag = FALSE, type="lower", lab=TRUE, lab_size = 2)

