library(nycflights13)
library(dplyr)
library(ggplot2)

data <- flights

# Distribution of departure delays
ggplot(data, aes(x = dep_delay)) +
  geom_histogram(binwidth = 10, na.rm = TRUE)

# Average departure delay by airline
data |>
  group_by(carrier) |>
  summarize(avg_delay = mean(dep_delay, na.rm = TRUE)) |>
  ggplot(aes(x = carrier, y = avg_delay)) +
  geom_col() +
  labs(title = "Average Departure Delay by Airline")

# Monthly departure delays
data |>
  group_by(month) |>
  summarize(avg_delay = mean(dep_delay, na.rm = TRUE)) |>
  ggplot(aes(x = month, y = avg_delay)) +
  geom_line() +
  geom_point()

# Flight distance versus arrival delay
ggplot(data, aes(x = distance, y = arr_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE)