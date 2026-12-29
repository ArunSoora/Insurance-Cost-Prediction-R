# Insurance Cost Prediction in R — SAMPLE DATA
# What: Predict insurance charges from age, BMI, children, smoker status
# Why: Understand which factors drive healthcare cost
# How: Load data, clean, linear regression, check R-squared and residuals
library(ggplot2)
df <- read.csv("sample_insurance_data.csv")
summary(df)
model <- lm(charges ~ age + bmi + children + smoker + sex + region, data = df)
summary(model)  # coefficients, p-values, R-squared
df$predicted <- predict(model, df)
ggplot(df, aes(x = charges, y = predicted)) +
  geom_point(alpha = 0.5) +
  geom_abline(slope = 1, intercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Actual vs Predicted Insurance Charges (Sample Data)",
       x = "Actual Charges", y = "Predicted Charges")
