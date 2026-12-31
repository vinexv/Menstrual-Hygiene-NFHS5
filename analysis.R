# Hygienic menstrual method use, female employment and literacy (NFHS-5, 2019-21)
data <- read.csv("menstrual_data.csv")
vars <- data[, c("employed", "hygienic_method", "literate")]

# Summary statistics and correlation
summary(vars)
sapply(vars, sd)
cor(data[, c("employed", "literate")])

# Simple linear regressions
m1 <- lm(hygienic_method ~ employed, data = data)
m2 <- lm(hygienic_method ~ literate, data = data)
summary(m1)
summary(m2)

# Multiple linear regression
m3 <- lm(hygienic_method ~ employed + literate, data = data)
summary(m3)
confint(m3, level = 0.95)
confint(m3, level = 0.99)
anova(m3)

# Jarque-Bera test for normality of residuals
res <- resid(m3)
n <- length(res)
z <- res - mean(res)
skew <- mean(z^3) / sd(res)^3   # sample SD, which reproduces the value in the paper
kurt <- mean(z^4) / sd(res)^4
JB <- n / 6 * (skew^2 + (kurt - 3)^2 / 4)
cat("Jarque-Bera:", JB, " p-value:", pchisq(JB, df = 2, lower.tail = FALSE), "\n")

# Plots
plot(data$employed, data$hygienic_method, main = "Hygienic Method vs. Employment",
     xlab = "Women Currently Employed (%)", ylab = "Hygienic Method Use (%)")
lines(lowess(data$employed, data$hygienic_method), col = "red")
plot(data$literate, data$hygienic_method, main = "Hygienic Method vs. Literacy",
     xlab = "Women Literate (%)", ylab = "Hygienic Method Use (%)")
lines(lowess(data$literate, data$hygienic_method), col = "blue")
hist(res, main = "Histogram of Residuals", xlab = "Residuals")
qqnorm(res, main = "Normal Probability (Q-Q) Plot")
qqline(res, col = "red")
