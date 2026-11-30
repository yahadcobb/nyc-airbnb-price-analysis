# NYC Airbnb Price Analysis

## Project Overview

This project investigates factors that influence Airbnb listing prices in New York City using exploratory data analysis (EDA) and multiple linear regression.

The analysis examines how room type, borough location, minimum-night requirements, review activity, host activity, and listing availability are associated with Airbnb pricing.

---

## Research Question

**What factors influence Airbnb listing prices in New York City?**

---

## Dataset

- Dataset: NYC Airbnb Open Data
- Source: Kaggle
- Observations: 48,895 Airbnb listings
- Geographic Scope: New York City

---

## Project Workflow

1. Data Import and Exploration
2. Data Cleaning and Quality Assessment
3. Exploratory Data Analysis (EDA)
4. Multiple Linear Regression Modeling
5. Model Diagnostics
6. Log Transformation and Model Improvement
7. Final Model Evaluation

---

## Key Findings

- Manhattan listings generally command the highest prices.
- Entire homes and apartments have higher prices than private or shared rooms.
- Location and room type are among the strongest predictors of Airbnb prices.
- Log-transforming the response variable substantially improved model performance.
- The final model explained approximately 49.8% of the variation in Airbnb listing prices.

---

## Visualizations

### Distribution of Airbnb Prices

![Distribution of Airbnb Prices](images/price_histogram.png)

The distribution of Airbnb prices is strongly right-skewed. Most listings fall at lower price points, while a small number of luxury properties create a long upper tail.

### Airbnb Prices by Room Type

![Airbnb Prices by Room Type](images/room_type_boxplot.png)

Entire homes and apartments have the highest median prices, while shared rooms have the lowest. Room type emerged as one of the strongest predictors in the final model.

### Airbnb Prices by Borough

![Airbnb Prices by Borough](images/borough_boxplot.png)

Manhattan listings generally command the highest prices among the five boroughs. Location was one of the most influential factors affecting Airbnb pricing.

---

## Project Deliverables

- Interactive Analysis in R
- Technical Report (PDF)
- Executive Presentation (PowerPoint)
- Supporting Visualizations

---

## Project Files

- Dataset: [AB_NYC_2019.csv](data/AB_NYC_2019.csv)
- Analysis Code: [nyc_airbnb_price_analysis.R](code/nyc_airbnb_price_analysis.R)
- Technical Report: [nyc_airbnb_price_analysis_report.pdf](reports/nyc_airbnb_price_analysis_report.pdf)
- Presentation: [nyc_airbnb_price_analysis_presentation.pptx](presentation/nyc_airbnb_price_analysis_presentation.pptx)

---

## Tools Used

- R
- ggplot2
- Multiple Linear Regression
- Statistical Modeling
- Data Visualization

---

## Skills Demonstrated

- Data Cleaning
- Missing Value Investigation
- Outlier Detection
- Exploratory Data Analysis (EDA)
- Statistical Modeling
- Multiple Linear Regression
- Model Diagnostics
- Data Visualization
- Business Communication

---

## Repository Structure

- **data/**
  - AB_NYC_2019.csv

- **code/**
  - nyc_airbnb_price_analysis.R

- **reports/**
  - nyc_airbnb_price_analysis_report.pdf

- **presentation/**
  - nyc_airbnb_price_analysis_presentation.pptx

- **images/**
  - price_histogram.png
  - room_type_boxplot.png
  - borough_boxplot.png

---

## Project Results

The original regression model explained approximately 11.2% of the variation in Airbnb prices.

After evaluating regression assumptions and applying a log transformation to the response variable, the final model explained approximately 49.8% of the variation in listing prices.

The analysis identified room type, neighborhood group, minimum nights, number of reviews, and annual availability as important predictors of Airbnb prices.

---

## Future Enhancements

Potential improvements for future versions of this projectroom counts
- Exploring machine learning models
- Investigating interaction effects between predictors
- Comparing predictive performance across modeling approaches

---

## Author

### Yahad Cobb

**M.S. Data Analytics Student**  
**Supply Chain Analytics Professional**

[LinkedIn Profile](https://www.linkedin.com/in/yahad-cobb-25236a117/)
