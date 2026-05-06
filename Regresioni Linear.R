install.packages("tidyverse")
library(tidyverse)
library(readr)

ai_job_market_insights <- read_csv("C:/Users/FT TECH/Desktop/Projekti DataScience/ai_job_market_insights.csv")

View(ai_job_market_insights)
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

ai_job_market_insights <- data.frame(
   
  ai_job_market_insights[,3], 

  ai_job_market_insights[,8],
  ai_job_market_insights[,10]  
)

View(ai_job_market_insights)

library(dplyr)

ai_job_market_insights <- ai_job_market_insights %>%
  mutate(Pune_Rritja_Projeksioni = recode(Pune_Rritja_Projeksioni,
                                          "Growth" = 1,
                                          "Decline" = 2,
                                          "Stable" = 3))





View(ai_job_market_insights)

library(stats)

fit <- lm(Pune_Rritja_Projeksioni ~  Madhesia_Kompanise + Paga_USD , 
          data = ai_job_market_insights)





plot(fit)         
plot(fit, which = 2) 
plot(fit, which = 4)


summary(fit)


library(dplyr)


view(ai_job_market_insights)
                                                           


new_ai_job_market_insights <- data.frame( 
  Madhesia_Kompanise = as.factor(c(3, 3, 1, 1)),
  Paga_USD = c(2, 2, 2, 1)
)



New_ai_job_market_insights <- data.frame( Madhesia_Kompanise = c(3,3,1,1),
                                          Paga_USD = c(2,2,2,1)) 

Neww_ai_job_market_insights <- data.frame( 
  Madhesia_Kompanise = c(3, 3, 1, 1),
  Paga_USD = c(3, 1, 2, 3)
)


predict(fit, newdata=new_ai_job_market_insights)
predict(fit, newdata=New_ai_job_market_insights)
predict(fit, newdata=Neww_ai_job_market_insights)






