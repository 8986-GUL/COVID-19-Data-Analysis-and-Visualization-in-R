# Load libraries
library(tidyverse)
library(lubridate)

# Read dataset
covid_data <- read_csv("owid-covid-data.csv")

# Filter for India
india_data <- covid_data %>% 
  filter(location == "India") %>%
  select(date, total_cases, new_cases, total_deaths, new_deaths)

# Convert date
india_data$date <- as.Date(india_data$date)

# Calculate moving average
india_data <- india_data %>%
  mutate(new_cases_ma = zoo::rollmean(new_cases, 7, fill = NA))

# Plot new cases
ggplot(india_data, aes(x = date, y = new_cases_ma)) +
  geom_line(color = "blue") +
  labs(title = "7-Day Moving Average of COVID-19 Cases in India",
       x = "Date", y = "Cases")
