

dates <- c("2004-10-26", "2004-10-27", "2004-10-28", "2004-10-29", "2004-10-30", "2004-10-31")

as.Date(dates)

2004-10-26 - 1

?seq.Date

## by month
fifteen_each_month <- seq(as.Date("2024/1/15"), by = "month", length.out = 12)

fifteen_each_week <- seq(as.Date("2024/1/15"), by = "week", length.out = 52)


install.packages("lubridate")
library(lubridate)

ymd("2025/12/5")
mdy("12/5/25")

help("lubridate")

ymd("1963-01-30")
ymd("1963-01-30") + 30
ymd("1963-01-30") + months(1)
ymd("1963-01-30") + dmonths(1)
ymd("1963-01-30") %m+% months(1)

set.seed(seed=1234)
DATE.DATA <- data.frame(Date=ymd("1963-01-30") %m+% months(0:11),
                        Score=rpois(n=12,lambda=6))

plot( DATE.DATA, type="l" )

plot( DATE.DATA, type="l", xlim=as.Date(c("1963-01-01","1965-01-01")) )

plot( x=as.numeric(DATE.DATA$Date), y=DATE.DATA$Score, type="l" )

## Q: Adding extras

plot( DATE.DATA, type="l", xlim=as.Date(c("1963-01-01","1965-01-01")) )
abline(v=as.Date("1963-12-25")+years(-1:2), col="red",lwd=3)

