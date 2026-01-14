install.packages(c("broom", "writexl","corrplot"))
library(broom)
library(corrplot)
library(writexl)
library(dplyr)

FINAL_DTA$LTRF_1 <- lag(FINAL_DTA$TRF_1,n=1)
FINAL_DTA$LTRF_2 <- lag(FINAL_DTA$TRF_2,n=1)
FINAL_DTA$LTRF_3 <- lag(FINAL_DTA$TRF_3,n=1)

model1 <- lm(LUMBER ~ LTRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])
model2 <- lm(LUMBER ~ LTRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])
model3 <- lm(LUMBER ~ LTRF_3 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])
model4 <- lm(US_HOU_ST ~ LTRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[23:63,])
model5 <- lm(US_HOU_ST ~ LTRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[23:63,])
model6 <- lm(US_HOU_ST ~ LTRF_3 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE,  data = FINAL_DTA[23:63,])
model7 <- lm(US_IMPQ_E ~ LTRF_1 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])
model8 <- lm(US_IMPQ_E ~ LTRF_2 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])
model9 <- lm(US_IMPQ_E ~ LTRF_3 + US_GDP  + US_PCE_INFL + EXCHANGE_RATE , data = FINAL_DTA[23:63,])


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

write_xlsx(model_outputs, "Final_Lag.xlsx")