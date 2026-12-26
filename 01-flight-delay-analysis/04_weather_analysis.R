library(nycflights13)
library(dplyr)
library(ggplot2)
library(patchwork)

#Investigating the relationship: weather conditions vs. flight delays
#gam means non-linear, lm: linear

data2 <- flights |>
  left_join(weather, by = c("origin", "time_hour"))

p1 <- ggplot(data2, aes(x = temp, y = dep_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(method = "gam", na.rm = TRUE)

p2 <- ggplot(data2, aes(x = humid, y = dep_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(method = "gam", na.rm = TRUE)

p3 <- ggplot(data2, aes(x = wind_speed, y = dep_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(method = "gam", na.rm = TRUE)

p4 <- ggplot(data2, aes(x = precip, y = dep_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(method = "gam", na.rm = TRUE)

p5 <- ggplot(data2, aes(x = visib, y = dep_delay)) +
  geom_point(alpha = 0.05, na.rm = TRUE) +
  geom_smooth(method = "gam", na.rm = TRUE)

p1 + p2 + p3 + p4 + p5