# Do shots predict goals? Linear models on 2020-21 and 2021-22 match statistics
# FTHG/FTAG = full-time home/away goals; HS/AS = shots; HST/AST = shots on target; HC/AC = corners

# Import the data
yr1 <- read.csv("2020-2021.csv")
yr2 <- read.csv("2021-2022.csv")
head(yr1)

model1 <- glm(FTHG~HS + AS, data = yr1)
summary(model1)

model2 <- glm(FTAG~HS + AS, data = yr1)
summary(model2)

model3 <- glm(FTHG~HST + AST, data = yr1)
summary(model3)

model4 <- glm(FTAG~HST + AST, data = yr1)
summary(model4)

model5 <- glm(FTHG~HS + AS, data = yr2)
summary(model5)

model6 <- glm(FTAG~HS + AS, data = yr2)
summary(model6)

model7 <- glm(FTHG~HST + AST, data = yr2)
summary(model7)

model8 <- glm(FTAG~HST + AST, data = yr2)
summary(model8)

model9 <- glm(FTHG~HST + HS + HC + AST + AS + AC, data = yr1)
summary(model9)

model10 <- glm(FTAG~HST + HS + HC + AST + AS + AC, data = yr1)
summary(model10)
