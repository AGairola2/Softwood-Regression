install.packages(c("broom", "writexl","corrplot"))
library(broom)
library(corrplot)
library(writexl)
library(dplyr)

model1 <- lm(LUMBER ~ TRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])
model2 <- lm(LUMBER ~ TRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])
model3 <- lm(LUMBER ~ TRF_3 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])
model4 <- lm(US_HOU_ST ~ TRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[22:63,])
model5 <- lm(US_HOU_ST ~ TRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[22:63,])
model6 <- lm(US_HOU_ST ~ TRF_3 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[22:63,])
model7 <- lm(US_IMPQ_E ~ TRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])
model8 <- lm(US_IMPQ_E ~ TRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])
model9 <- lm(US_IMPQ_E ~ TRF_3 + US_GDP + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[22:63,])

model1_tidy <- tidy(model1)
model2_tidy <- tidy(model2)
model3_tidy <- tidy(model3)
model4_tidy <- tidy(model4)
model5_tidy <- tidy(model5)
model6_tidy <- tidy(model6)
model7_tidy <- tidy(model7)
model8_tidy <- tidy(model8)
model9_tidy <- tidy(model9)

model_outputs <- list(
  
  "Lumber ~ TRF1" = model1_tidy,
  "Lumber ~ TRF2" = model2_tidy,
  "Lumber ~ TRF3" = model3_tidy,
  "Housing ~ TRF1" = model4_tidy,
  "Housing ~ TRF2" = model5_tidy,
  "Housing ~ TRF3" = model6_tidy,
  "US Imports ~ TRF1" = model7_tidy,
  "US Imports ~ TRF2" = model8_tidy,
  "US Imports ~ TRF3" = model9_tidy
  
)

write_xlsx(model_outputs, "Final_NoLag.xlsx")