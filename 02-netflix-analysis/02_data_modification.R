library(tidytuesdayR)
library(dplyr)
library(ggplot2)

netflix <- tt_load("2025-07-29")

movies <- netflix[[1]]
shows <- netflix[[2]]

combine_data <- bind_rows(movies, shows)
View(combine_data)

##Data transformation##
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

##Data manipulation##
#Extract the release year from release_date.
w_release_year <- combine_data |>
  mutate(release_year = as.integer(format(release_date, "%Y")))
View(combine_data)

#Calculate average views by release year.
w_release_year |>
  group_by(release_year) |>
  summarize(avg_views = mean(views, na.rm = TRUE))

#Compare viewing hours for older and newer content.
w_release_year <- w_release_year|> group_by(release_year) |> summarize(total_hours = sum(hours_viewed))
library(ggplot2)
ggplot(w_release_year, aes(x = release_year, y = total_hours)) +
  geom_line(color = "red", linewidth = 1) +
  geom_point(color = "red", size = 2.5) +
  scale_y_continuous(labels = scales::label_number(scale = 1e-9, suffix = "B")) +
  scale_x_continuous(breaks = seq(2010, 2025, 3)) +
  labs(
    title = "Netflix Viewing Hours by Content Release Year",
    subtitle = "Combined viewing hours across reporting periods",
    x = "Release Year",
    y = "Total Viewing Hours",
    caption = "Source: Netflix Engagement Reports"
  ) +
  theme(
    plot.title = element_text(size = 14, face = "bold"),
    plot.subtitle = element_text(size = 11),
  )

library(stringr)
w_release_year |> filter(str_detect(string, pattern))

#Text manipulation
#Find titles containing the word 'Season'.
library(stringr)
library(tidyr)
combine_data |> select(title, release_date) |>
  filter(str_detect(title, "Season")) |> count()
#Convert runtime from text into numerical minutes.
combine_data <-combine_data |>
  mutate(
    hours = replace_na(as.numeric(str_remove(str_extract(runtime, "[0-9]+H"), "H"))),
    minutes = replace_na(as.numeric(str_remove(str_extract(runtime, "[0-9]+M"), "M"))),
    seconds = replace_na(as.numeric(str_remove(str_extract(runtime, "[0-9]+S"), "S"))),
    run_time_minutes = hours*60+minutes+seconds/60
  )
#Identify shows with multiple seasons using their titles.