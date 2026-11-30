# Airbnb Price Analysis in New York City
# Author: Yahad Cobb
# Objective: Identify factors associated with Airbnb listing prices using
# exploratory data analysis and multiple linear regression.

# ==================================================
# Data Import and Initial Exploration
# ==================================================

# Import Airbnb dataset from project folder

# Store dataset in an object named 'airbnb'
airbnb <- read.csv("AB_NYC_2019.csv")

# Display the first six rows of the dataset (verify data imported correctly)
head(airbnb)

# Display the dimensions
dim(airbnb)

# Display the names of all variables
names(airbnb)

# Display the structure
str(airbnb)

# ==================================================
# Data Cleaning and Quality Assessment
# ==================================================

# Count number of missing values in each variable
colSums(is.na(airbnb))

# Data Quality Check Results
# Missing Values:
# reviews_per_month = 10,052 missing values
# all other variables = 0 missing values

# Potential explanation:
# Listings with no reviews may not have a reviews_per_month value.

# I will investigate before deciding how to handle the missing data.

# Count number of listings with zero reviews
sum(airbnb$number_of_reviews == 0)

# Missing Value Investigation
# reviews_per_month contains 10,052 missing values.
# I verified that there are 10,052 listings with number_of_reviews = 0.
# The missing values appear to be legitimate and likely indicate listings that
# have never received a review. 

# Display summary for all variables
summary(airbnb)

# Price Quality Check
# Summary statistics revealed:
# Minimum price = $0
# Maximum price = $10,000

# I will investigate these values before deciding whether they should be removed
# from the analysis.

# Count number of listings with a price of $0
sum(airbnb$price == 0)

# Zero-Price Investigation

# Found 11 listings with a price of $0.
# Because Airbnb listings generally should not have a nightly price of $0, these
# observations are likely data entry errors or special cases.
# Since only 11 out of 48,895 listings are affected, removing them should have
# negligible impact on results.
# I will likely remove these observations before fitting regression models.

# Create a cleaned dataset that excludes listings with price = 0
# The original dataset remains unchanged
airbnb_clean <- subset(airbnb, price > 0)

# Created a cleaned dataset
# Removed:
# Listings with price = 0
# The original dataset remains unchanged in 'airbnb'
# Cleaned dataset is stored in 'airbnb_clean'

# Check the dimensions of cleaned dataset
dim(airbnb_clean)

# Verification
# Original dataset: 48,895 observations
# Cleaned dataset: 48,884 observations
# Exactly 11 zero-price listings were removed.
# The cleaned dataset will be used for all

# Display selected percentiles for price
quantile(airbnb_clean$price,
         probs = c(0.90, 0.95, 0.99, 0.995, 1.00))

# Price Distribution Investigation
# 90% of listings are priced at $269 or less
# 95% of listings are priced at $355 or less
# 99% of listings are priced at $799 or less
# 99.5% of listings are priced at $1,000 or less

# The maximum observed price is $10,000.

# This indicates the presence of extreme high-priced outliers.
# I will investigate them before deciding whether they should remain in the
# final analysis dataset.

# Count listings with prices greater than $1,000
sum(airbnb_clean$price > 1000)

# High-Price Listings Investigation

# Found 239 listings with prices greater than $1,000.
# While these listings are unusual compared to most Airbnb properties in the
# dataset, they could represent luxury rentals rather than incorrect data. 
# Instead of removing them, I will keep them in the dataset and evaluate their
# impact during the visualization and regression analysis phases.

# ==================================================
# Exploratory Data Analysis (EDA)
# ==================================================

# Research Question

# What factors influence Airbnb listing prices in New York City?

# Response variable:
# Price

# Goal:
# Identify which listing characteristics are associated with higher or lower
# Airbnb prices. 
 
# Display summary for all variables
summary(airbnb_clean)

# Load the ggplot2 package for data visualization
library(ggplot2)

# Create a histogram of Airbnb listing prices
ggplot(airbnb_clean, aes(x = price)) + geom_histogram(binwidth = 25, fill = "steelblue",  color = "black") +
  labs(
    title = "Distribution of Airbnb Listing Prices in New York City",
    x = "Price (USD per Night)",
    y = "Number of Listings"
) +
theme_minimal()

# Interpretation:
# The distribution of Airbnb prices is right-skewed.
# Most listings are concentrated at lower price levels.
# A small number of very expensive listings create a long tail on the right 
# side of the distribution.

# This suggests the presence of high-price listings that increase the overall
# mean price.

# Create a boxplot of price by room type
ggplot(airbnb_clean, aes(x = room_type, y = price)) +
  geom_boxplot(fill = "lightblue") +
  labs(
    title = "Airbnb Prices by Room Type",
    x = "Room Type",
    y = "Price (USD per Night)"
  ) +
  theme_minimal()

# Interpretation:
# Entire home/apartment listings appear to have the highest median price.
# Followed by private rooms and shared rooms.

# This suggests that room type is likely an important factor influencing Airbnb
# listing prices in NYC.

# The large number of high-price outliers causes boxplots to appear compressed
# near bottom of graph.

# Create a boxplot with the y-axis limited to $1,000.
ggplot(airbnb_clean, aes(x = room_type, y = price)) +
  geom_boxplot(fill = "lightblue") +
  coord_cartesian(ylim = c(0, 1000)) +
  labs(
    title = "Airbnb Prices by Room Type",
    x = "Room Type",
    y = "Price (USD per Night)"
  ) +
  theme_minimal()

# Interpretation:
# Entire home/apartment listings have the highest median price. 
# Shared rooms have the lowest median price.

# The differences between the boxplots suggest that room type may be an
# important predictor of Airbnb prices.

# Limiting the y-axis improves readability and allows the typical listing prices
# to be compared more easily.

# Create a boxplot of price by NYC borough
ggplot(airbnb_clean, aes(x = neighbourhood_group, y = price)) +
  geom_boxplot(fill = "lightgreen") +
  coord_cartesian(ylim = c(0, 1000)) +
  labs(
    title = "Airbnb Prices by Borough",
    x = "Borough",
    y = "Price (USD per Night)"
  ) +
  theme_minimal()

# Interpretation:
# Manhattan has the highest median Airbnb price among the five boroughs.

# This suggests that location plays an important role in determining Airbnb
# listing prices in NYC.

# Differences in neighborhood demand, tourism activity, and proximity to major
# attractions may contribute to the observed prices differences across boroughs. 

# Create a scatterplot of price vs minimum nights
ggplot(airbnb_clean, aes(x = minimum_nights, y = price)) +
  geom_point(alpha = 0.3,  color = "steelblue") +
  coord_cartesian(xlim = c(0, 100), ylim = c(0, 100)) +
  labs(
    title = "Airbnb Price vs. Minimum Nights",
    x = "Minimum Nights",
    y = "Price (USD per Night)"
  ) +
  theme_minimal()

# Interpretation:
# There does not appear to be a strong relationship between minimum nights and
# listing price.

# Most listings require between 1 and 30 minimum nights.
# Prices vary within this range.

# Based on the scatterplot, minimum nights may not be as influential as room
# type or neighborhood group.

# Create a scatterplot of prices versus number of reviews
ggplot(airbnb_clean, aes(x = number_of_reviews, y = price)) +
  geom_point(alpha = 0.3,  color = "darkgreen") +
  coord_cartesian(xlim = c(0, 300), ylim = c(0, 1000)) +
  labs(
    title = "Airbnb Price vs. Number of Reviews",
    x = "Number of Reviews",
    y = "Price (USD per Night)"
  ) +
  theme_minimal()

# Interpretation:
# The scatterplot suggests a weak negative relationship between price and number
# of reviews.

# Listings with a large number of reviews tend to have lower prices.
# Higher-priced listings have relatively few reviews.

# Although a relationship exists, the pattern is not strong and substantial
# variation is present.

# ==================================================
# Data Preparation for Modeling
# ==================================================

# Convert room type to a factor variable
airbnb_clean$room_type <- as.factor(airbnb_clean$room_type)

# Convert neighbourhood group to a factor variable
airbnb_clean$neighbourhood_group <- as.factor(airbnb_clean$neighbourhood_group)

# ==================================================
# Multiple Linear Regression Model
# ==================================================

# Fit a multiple linear regression model
price_model <- lm(
  price ~ room_type +
    neighbourhood_group +
    minimum_nights +
    number_of_reviews +
    reviews_per_month +
    calculated_host_listings_count + 
    availability_365,
  data = airbnb_clean
)

# Display regression results
summary(price_model)

# Initial Regression Findings
# Room type is one of the strongest predictors of Airbnb listing price.
# Neighbourhood group also appears to influence price (Manhattan listing).
# Availability throughout the year has a positive relationship with price.
# Reviews per month and host listing count don't appear to contribute strongly
# to this model.
# A simplified model may be considered later.

# Display the complete regression summary
summary(price_model)

# Regression Interpretation
# Room type and neighbourhood group appear to be the strongest predictors of
# Airbnb listing price.
# Listings located in Manhattan have higher prices than listings in the other
# boroughs.
# Private rooms and shared rooms have lower prices than entire home/apartment
# listings.
# Availability, number of reviews, and minimum nights show statistically
# significant relationships with listing price.
# Reviews per month host listing count don't appear to contribute substantially
# to the model.

# ==================================================
# Regression Diagnostics and Assumption Checks
# ==================================================

# Create the standard regression diagnostic plots
par(mfrow = c(2, 2))

plot(price_model)

# Assumption Check: Residuals vs Fitted
# The residuals don't appear to be randomly scattered.
# As the fitted values increase, the spread of residuals also increases.
# This suggests that the model may not explain price equally across all
# listings.

# Assumption Check: Normal Q-Q Plot
# The points do not closely follow the reference line, especially at the upper
# end of the plot.
# This suggests that the residuals may not be normally distributed.
# The presence of very expensive Airbnb listings may be contributing to this
# pattern.

# Assumption Check: Scale-Location Plot
# The red line is not completely flat and the spread of the points appears to
# increase as the fitted values grow.
# This suggests that the amount of variation in the residuals is not consistent
# across the dataset.

# Assumption Check: Residuals vs Leverage
# A few observations stand out from the rest of the data.
# These listings may have a larger influence on the regression model than most
# other observations.
# They could represent unusually high-priced Airbnb listings. 

# Overall Assumption Check
# The diagnostic plots suggest that some regression assumptions may not be fully
# satisfied.
# The residuals don't appear to be normally distributed.
# The spread of the residuals changes across fitted values.
# This is likely due to highly skewed nature of Airbnb prices and the presence
# of some very expensive listings. 
# Despite these issues, the model still provides useful information about which
# factors are associated with Airbnb listing prices. 

# ==================================================
# Log-Transformed Regression Model
# ==================================================

# Create a log-transformed price variable
airbnb_clean$log_price <- log(airbnb_clean$price)

log_price_model <- lm(
  log_price ~ room_type +
    neighbourhood_group +
    minimum_nights +
    number_of_reviews +
    reviews_per_month +
    calculated_host_listings_count +
    availability_365,
  data = airbnb_clean
)

# Display summary statistics for the new log-transformed variable
summary(airbnb_clean$log_price)

# Fit a multiple linear regression model using log-transformed price
log_price_model <- lm(
  log_price ~ room_type +
    neighbourhood_group +
    minimum_nights +
    number_of_reviews +
    reviews_per_month +
    calculated_host_listings_count +
    availability_365,
  data = airbnb_clean
)

# Display the results of the log-transformed regression model
summary(log_price_model)

# ==================================================
# Final Model Evaluation and Conclusions
# ==================================================

# Model Comparison
# The log-transformed price model performed much better than the original price
# model.
# The original model explained about 11.2% of the variation in Airbnb prices.
# The log-transformed model explained about 49.8%.
# This suggests that using the logarithm of price provides a much better
# representation of the relationships between listing characteristics and
# price.

# Create diagnostic plots for the log-transformed model
par(mfrow = c(2, 2))

plot(log_price_model)

# Assumption Check: Residuals vs Fitted
# The residuals appear to be more evenly spread than in the original model.
# There is still some variation, but the overall pattern looks more consistent.
# This suggests that the log transformation improved the model fit.

# Assumption Check: Normal Q-Q Plot
# The points are closer to the reference line than they were in the original
# model.
# Some departures are still present at the ends of the distribution.
# Overall, the residuals appear to be closer to a normal distribution after the
# log transformation.

# Assumption Check: Scale-Location Plot
# The spread of the residuals appears more consistent across the fitted values
# compared to the original model.
# Some variation remains but the log-transformed model shows improvement in
# meeting the constant variance assumption.

# Assumption Check: Residuals vs Leverage Plot
# A few observations still stand out, but the influence of extreme listings
# appears less severe than in the original model.
# No major issues are evident, although some influential observations remain.

# Overall Assumption check
# The diagnostic plots indicate that the log-transformed model performs better
# than the original price model.
# The residuals appear more evenly distributed.
# The normality and constant variance assumptions show noticeable improvement
# after the transformation.
# Some deviations from the assumptions remain.
# The log-transformed model provides a better fit to the Airbnb data and was
# selected as the final model.

