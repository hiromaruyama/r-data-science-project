library(tidytuesdayR)
library(dplyr)
library(ggplot2)

netflix <- tt_load("2025-07-29")

movies <- netflix[[1]]
shows <- netflix[[2]]

combine_data <- bind_rows(movies, shows)
View(combine_data)

#Data transformation
#Add a content type column using mutate().
movies <- movies |>
  mutate(content_type = "Movie")

shows <- shows |>
  mutate(content_type = "TV Show")

# Combine the two tables
combine_data <- bind_rows(movies, shows)

#Calculate the percentage of records belonging to each content type.
combine_data |>
  count(content_type) |>
  mutate(percentage = n / sum(n) * 100)  

#Calculate total viewing hours by content type and reporting period.
combine_data |>
  group_by(content_type, report) |>
  summarize(total_hours = sum(hours_viewed, na.rm= TRUE)) |>
  arrange(desc(total_hours))

#IN SQL equivalent to: 
#SELECT content_type, report, SUM(hours_viewed) AS total_hours, FROM combine_data
#GROUP BY content_type, report
#ORDER BY total_hours DESC;
