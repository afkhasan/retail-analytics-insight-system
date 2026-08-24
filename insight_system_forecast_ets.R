##Retail Analytics Insight System 
##Forecast 
##Mohammed Hasan

library(readr)
library(dplyr)
library(lubridate)
library(forecast)
library(ggplot2)

#Load Dataset (check to make sure dataset path is correct)
data <- read_csv("data/Cleaned_Warehouse_and_Retail_Sales.csv")

data <- data %>%
  rename(
    Year             = YEAR,
    Month            = MONTH,
    Supplier         = SUPPLIER,
    Item_Code        = `ITEM CODE`,
    Item_Description = `ITEM DESCRIPTION`,
    Item_Type        = `ITEM TYPE`,
    Retail_Sales     = `RETAIL SALES`,
    Retail_Transfers = `RETAIL TRANSFERS`,
    Warehouse_Sales  = `WAREHOUSE SALES`
  )

data <- data %>%
  mutate(
    Date = ymd(paste(Year, Month, "01"))
  )

monthly_retail <- data %>%
  group_by(Date) %>%
  summarise(
    Total_Retail_Sales = sum(Retail_Sales, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(Date)

# Check
print(head(monthly_retail))
print(tail(monthly_retail))

#Convert to time series object (monthly frequency = 12)
start_year  <- year(min(monthly_retail$Date))
start_month <- month(min(monthly_retail$Date))

retail_ts <- ts(
  monthly_retail$Total_Retail_Sales,
  start = c(start_year, start_month),
  frequency = 12
)

#ETS model
fit_ets <- ets(retail_ts, model = "AAA")

summary(fit_ets)

#Forecast
fc_ets <- forecast(fit_ets, h = 36)

#Plot
autoplot(fc_ets) +
  ggtitle("Forecast of Monthly Retail Sales (ETS Model)") +
  xlab("Year") +
  ylab("Monthly Retail Sales")

#Residuals
res <- residuals(fit_ets)

#Residuals over time
autoplot(res) +
  ggtitle("Residuals Over Time (ETS Model)") +
  xlab("Time") +
  ylab("Residuals")

#Histogram of residuals
qplot(res, bins = 30) +
  ggtitle("Histogram of Residuals") +
  xlab("Residual") +
  ylab("Count")

#ACF of residuals
Acf(res, main = "ACF of Residuals")


