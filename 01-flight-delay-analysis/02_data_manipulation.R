library(nycflights13) #Using the nycflight; structure can be found using 
library(dplyr)

data <- flights

# Flights delayed by more than 60 minutes
flight <- data |>
  filter(dep_delay > 60)

# Top five airlines by average departure delay
five_airline <- data |>
  group_by(carrier) |>
  summarize(avg_delay = mean(dep_delay, na.rm = TRUE)) |>
  arrange(desc(avg_delay)) |>
  slice_head(n = 5)

# Percentage of delayed flights with known delay
data |>
  filter(!is.na(dep_delay)) |>
  summarize(
    total = n(),
    delayed = sum(dep_delay > 0),
    percentage = delayed / total * 100
  )

# Average arrival delay by hour
data |>
  filter(!is.na(hour), !is.na(arr_delay)) |>
  group_by(hour) |>
  summarize(avg_delay = mean(arr_delay)) |>
  arrange(avg_delay)

# Join flight and airline information (Left-join)
data2 <- left_join(flights, airlines, by = "carrier")