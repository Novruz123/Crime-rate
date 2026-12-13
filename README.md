# Crime Rate Prediction (Linear Regression)

## Project Overview
This project analyzes reported crime incidents in the US (`crimes.csv`) to identify key socioeconomic and demographic factors influencing crime rates. Using R, a Multiple Linear Regression model was built to help understand patterns that can assist in reducing and preventing crime.

## Objectives & Methodology
The analysis follows a structured data science workflow:
1. **Data Cleaning:** Standardized column names for smooth modeling.
2. **Multicollinearity Removal:** Applied Variance Inflation Factor (**VIF**) to detect and remove highly correlated predictors.
3. **Feature Standardization:** Scaled numerical features using Z-score standardization (`scale()`).
4. **Train-Test Split:** Split the dataset into training (80%) and testing (20%) sets (`set.seed(123)`).
5. **Model Building:** Built an Ordinary Least Squares (OLS) linear regression model and iteratively removed statistically insignificant variables ($p > 0.05$).
6. **Model Evaluation & Overfitting Check:** Evaluated performance on both training and test datasets using **RMSE** and **Adjusted R-squared**.

## Technologies & Libraries Used
* **Language:** R
* **Libraries:** `tidyverse`, `readr`, `inspectdf`, `faraway`

## Key Results
* **Train RMSE:** `[0.1472484]` | **Test RMSE:** `[0.1421895 ]`
* **Train Adjusted R²:** `[0.5936579]` | **Test Adjusted R²:** `[0.6380432]`
* **Overfitting Check:** Training and test metrics are closely aligned, indicating that the model generalizes well without overfitting.

## How to Run
1. Clone this repository:
   ```bash
  git clone https://github.com/Novruz123/Crime-rate.git
