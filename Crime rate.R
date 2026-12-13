# 1. Find multicollinearity by applying VIF;
# 2. Standardize features;
# 3. Split data into train and test sets using seed=123;
# 4. Build linear regression model. p value of variables should be max 0.05;
# 5. Calculate RMSE and Adjusted R-squared;
# 6. Check overfitting.







library(inspectdf)
library(readr)
library(faraway) # wif hesablamaq üçün
library(caTools) # train test e bolmek ucun
crimes <- read_csv("C:\Users\Orbit\Downloads\crimes (1).csv")
crimes %>% view()


names(crimes) <- names(crimes) %>% 
  str_replace_all(" ","_") %>% 
  str_replace_all("-","_") %>% 
  str_replace_all("/","_")


target <- crimes %>% select(ncol(crimes)) %>% names()
features <- crimes %>% select(-(target)) %>% names()

#ilkin xetti model qururuq
f <- as.formula(paste(target,paste(features, collapse = " + "), sep = '~'))
model_vif <- lm(f, data = crimes)


while(max(faraway::vif(model_vif)) >= 5) {
  features <- faraway::vif(model_vif) %>% 
    sort(decreasing = TRUE) %>% 
    .[-1] %>% 
    names()
  
  f <- as.formula(paste(target,paste(features,collapse = " + "), sep = " ~ "))
  model_vif = lm(f, data = crimes)
}


crimes_clean <- crimes %>% select(all_of(target),all_of(features))


crimes_scaled <- crimes_clean
crimes_scaled[, features] <- scale(crimes_scaled[, features])


set.seed(123)
index <- sample(1:nrow(crimes_scaled), size = 0.8 * nrow(crimes_scaled))

train <- crimes_scaled[index, ]
test <- crimes_scaled[-index, ]


f <- as.formula(paste(target, paste(features, collapse = " + "), sep = " ~ "))
model <- lm(f, data = train)

# p-value > 0.05 olan dəyişənləri çıxarmaq üçün
while(TRUE) {
  p_vals <- summary(model)$coefficients[-1, 4] # Intercept-i çıxırıq
  max_p <- max(p_vals)
  
  if (max_p > 0.05) {
    # Ən böyük p-value-su olan dəyişəni silirik
    drop_var <- names(which.max(p_vals))
    features <- features[features != drop_var]
    
    f <- as.formula(paste(target, paste(features, collapse = " + "), sep = " ~ "))
    model <- lm(f, data = train)
  } else {
    break # Bütün dəyişənlərin p-value-su <= 0.05 olduqda dayanır
  }
}

# Yekun modelin nəticəsinə baxırıq
summary(model)






# Proqnozlar (Predictions)
train_pred <- predict(model, newdata = train)
test_pred  <- predict(model, newdata = test)

# Həqiqi dəyərlər (Actual)
train_actual <- train[[target]]
test_actual  <- test[[target]]

# 1. RMSE hesablanması
train_rmse <- sqrt(mean((train_actual - train_pred)^2))
test_rmse  <- sqrt(mean((test_actual - test_pred)^2))

# 2. Adjusted R-squared hesablanması
train_adj_r2 <- summary(model)$adj.r.squared

# Test set üçün Adjusted R2 düsturu:
n <- nrow(test)
p <- length(features)
test_r2 <- 1 - sum((test_actual - test_pred)^2) / sum((test_actual - mean(test_actual))^2)
test_adj_r2 <- 1 - (1 - test_r2) * (n - 1) / (n - p - 1)

# Nəticələri cədvəl şəklində görək
data.frame(
  Dataset = c("Train", "Test"),
  RMSE = c(train_rmse, test_rmse),
  Adjusted_R2 = c(train_adj_r2, test_adj_r2)
)

















