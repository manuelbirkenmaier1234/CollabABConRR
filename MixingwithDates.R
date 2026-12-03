## ===== 3.1 QUESTIONS =====

## Q: Create a vector of strings that contain dates
mydates <- c("1999-04-01", "2020-10-01", "2026-12-24")

## Q: Convert the strings to dates using Base R's as.Date()
newmydates <- as.Date(mydates)

## Q: Explore adding and subtracting dates?
newmydates + 1

## Q: Explore comparing dates (with logical operators, e.g. <)

as.Date("1999-04-01") < as.Date("2020-10-01")
as.Date("1999-04-01") > as.Date("2020-10-01")

## ===== 3.2 QUESTIONS =====

## Q: Create a vector of dates for the 15th of every month for 2024 and 2025
?seq.Date
seq.Date(from = "2024/01/15", to = "2025-12-30", by = "month")
seq(as.Date("2024-01-15"), by = "month", length.out  = 12)

## Q: Create a vector of dates for every 4 weeks across 2024 and 2025
veqweeks <- seq(as.Date("2024-01-01"), by = "4 weeks", length.out = 52)
veqweeks
## Q: Explore how these vector differ
#the month vector increases month by 1 and keeps the dates, whereas
#the weeks function acutally increases by 28 days

## ===== 3.3 QUESTIONS =====

## Q: Explore lubridate's functions for converting strings to date objects

library("lubridate")
ymd("2025/12/5")
mdy("12/5/25")

## Q: Review the lubridate help file, specifically the "Parsing dates" section

help("lubridate")