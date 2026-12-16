# R statistics projects

Two analyses from my statistics coursework, written in R.

## 1. Child food insecurity in the four largest US states (`food-insecurity-anova.R`)
**Question:** does the child food-insecure population differ across California, Florida, New York, and Texas (2016 to 2020)?

- Boxplots by state to compare medians and spread
- One-way ANOVA (p = 6.23e-08, so the state means are not all equal)
- Bonferroni-adjusted pairwise t-tests to see which states differ
- Assumption checks: residuals vs. fitted, Levene's test for equal variance, Q-Q plot and Shapiro-Wilk test for normality

Packages: `tidyverse`, `ggpubr`, `readxl`, `car`

## 2. Do shots predict goals? (`soccer-shots-goals-glm.R`)
**Question:** how well do total shots, shots on target, and corners predict full-time home and away goals?

- Match statistics for the 2020-21 and 2021-22 seasons (football-data.co.uk format: `FTHG`, `FTAG`, `HS`, `AS`, `HST`, `AST`, `HC`, `AC`)
- Ten linear models (`glm`) comparing total shots vs. shots on target, fit separately for each season
- Combined models with shots, shots on target, and corners for both teams

## Data
The data files are not included. The ANOVA script opens an Excel file with `file.choose()`; the soccer script expects `2020-2021.csv` and `2021-2022.csv` in the working directory.
