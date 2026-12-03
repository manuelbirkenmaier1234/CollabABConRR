library(ggplot2)
library(forcats)
dataA <- read.csv("dataA.csv")
str(dataA)
head(dataA)

ggplot(dataA, aes(x = fct_infreq(continent))) +
  geom_bar(fill = "steelblue") +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.4) +
  labs(x = "Continent", y = "Frequency") +
  theme_minimal()
