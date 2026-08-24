# Retail Sales Analytics System

An end-to-end data analytics project that transforms raw warehouse and retail sales data into a structured relational database, interactive Tableau dashboard, SQL-based business analysis, and time-series sales forecast.

The project demonstrates a complete analytics workflow using **MySQL, Tableau, R, and data visualization techniques**.

---

## Project Overview

The goal of this project was to develop a retail analytics system capable of organizing, analyzing, visualizing, and forecasting warehouse and retail sales data.

### Project Workflow

**Raw Data → Data Cleaning → MySQL Database → SQL Analysis → Tableau Dashboard → ETS Forecasting**

The analysis focuses on identifying:

- Retail and warehouse sales trends
- Seasonal sales patterns
- Supplier performance
- Product and item-type performance
- Retail versus warehouse sales behavior
- Future monthly retail sales

---

## Dataset

This project uses the **Warehouse and Retail Sales** dataset provided by Montgomery County, Maryland through Data.gov.

**Original Data Source:**  
https://catalog.data.gov/dataset/warehouse-and-retail-sales

The source dataset is published as public-domain data.

The cleaned dataset used for this project is included:
[View Full cleaned dataset](Cleaned_Warehouse_and_Retail_Sales.csv)

The project analyzes the data used at the time of the analysis. The original source dataset may have been updated since this project was completed.

---

## Technologies Used

- **MySQL** — Relational database design and data storage
- **Tableau** — Interactive dashboard development
- **R** — Time-series forecasting and residual diagnostics
- **Excel** — Data preparation

---

## Database Design

A **star schema** was developed in MySQL to organize the cleaned sales data.

The database consists of one central fact table and three dimension tables:

| Table | Type | Purpose |
|---|---|---|
| `sales_info` | Fact Table | Stores retail, transfer, and warehouse sales |
| `suppliers` | Dimension | Stores supplier information |
| `items` | Dimension | Stores item descriptions and item types |
| `date_dim` | Dimension | Stores year and month information |

The `sales_info` table connects to each dimension through foreign keys.

### Database Structure

- `Sales_ID` — Primary key for sales records
- `Date_ID` — Links sales to `date_dim`
- `Supplier_ID` — Links sales to `suppliers`
- `Item_Code` — Links sales to `items`

[View the complete database definition](database_schema.sql)

### Entity Relationship Diagram

![Database ERD](images/erd.png)

---

## SQL Analysis

SQL queries were developed to answer business-oriented questions and analyze the sales data.

The analysis includes:

- Yearly and monthly sales performance
- Top-performing suppliers
- Product and item-type performance
- Retail versus warehouse sales comparisons
- Seasonal sales patterns

[View the analytical SQL queries](analysis_queries.sql)

---

## Tableau Dashboard

An interactive Tableau dashboard was developed using data from the MySQL relational database.

The dashboard includes:

- Sales KPI summaries
- Monthly and yearly sales trends
- Retail and warehouse sales comparisons
- Supplier performance analysis
- Product category analysis
- Seasonal patterns
- Interactive filters

### Dashboard Overview

![Dashboard Overview](images/dashboard_overview.png)

![Sales Trends](images/dashboard_sales.png)

![Supplier Analysis](images/dashboard_sales2.png)

![Category Analysis](images/dashboard_forecast.png)

---

## Sales Forecasting

Both linear and ETS models were tested to see which would yield better results. The ETS model was more favorable by far.

The model was then used to generate a **36-month retail sales forecast**.

The forecasting code is available in:
[View the forecasting code](insight_system_forecast_ets.R)

### Forecast

![ETS Sales Forecast](images/forecast.png)

### Model Evaluation

Residual diagnostics were used to evaluate model adequacy, including:

- Histogram of residuals
- Autocorrelation function (ACF)

### Residual Diagnostics

![Residual Diagnostics](images/forecast_residuals.png)

---

## Key Project Outcomes

This project demonstrates the ability to:

- Transform raw data into an analysis-ready dataset
- Design and implement a relational database
- Develop fact and dimension tables using a star schema
- Use SQL joins, aggregations, grouping, and filtering
- Connect a MySQL database to Tableau
- Build interactive business intelligence dashboards
- Perform time-series forecasting in R
- Evaluate forecasting models using residual diagnostics
- Communicate analytical findings through visualizations and reporting

---

## Final Report

Additional details regarding the project's methodology, database development, SQL analysis, and conclusions are here:
[View the full report](insight_system_report.pdf)

---
