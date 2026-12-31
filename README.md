
# Menstrual Hygiene, Female Employment and Literacy in India

Econometrics course project by Shashwat Choubey and Arunima Jegajeevaraman,
BS Economic Sciences, IISER Bhopal.

## Question
Is the use of hygienic menstrual methods across Indian states related to
women's employment and literacy?

## Data
National Family Health Survey (NFHS-5), 2019-21, for 28 states and 8 UTs.

| Variable | Meaning | Age group |
|---|---|---|
| `hygienic_method` | Women using hygienic menstrual methods (%) | 15-24 |
| `employed` | Women currently employed (%) | 15-49 |
| `literate` | Women who are literate (%) | 15-49 |

## Method
Simple and multiple linear regression in R, with confidence intervals,
ANOVA and a Jarque-Bera test on the residuals.

## Results
- Literacy: coefficient 0.63 (p = 0.0004)
- Employment: coefficient 0.06 (p = 0.78), not significant
- R² = 0.32

## Limitations
The sample is small and cross-sectional, the age groups differ, and factors
such as income are left out. The results show association, not causation.

## Files
- `menstrual_data.csv`: state-level data
- `analysis.R`: script, rebuilt from the paper's data and output
- `Menstrual_Hygiene_Paper_corrected.pdf`: full paper

## How to run
Keep the script and data in one folder, set it as the working directory and run:
`source("analysis.R", echo = TRUE)`
