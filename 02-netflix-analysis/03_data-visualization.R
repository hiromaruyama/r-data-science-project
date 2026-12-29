library(tidytuesdayR)
library(dplyr)
library(ggplot2)

netflix <- tt_load("2025-07-29")

movies <- netflix[[1]]
shows <- netflix[[2]]

#install.packages("lubridate")
library(lubridate) #For converting character into 

movies<-movies|> mutate(content="Movie")
movies <- movies |>
  mutate(runtime_minutes = period_to_seconds(hms(runtime)) / 60)
shows<-shows|> mutate(content="TV Show")
shows <- shows |>
  mutate(runtime_minutes = period_to_seconds(hms(runtime)) / 60)

combine_data <- bind_rows(movies, shows)
View(combine_data)

#Total Viewing Hours by content (Movie vs. TV Shows)
content_view_graph<- combine_data |>
  group_by(content) |> summarize(total_hours = sum(hours_viewed, na.rm = TRUE)) |>
  ggplot(aes(x = content, y = total_hours, fill = content)) +
  geom_col() +
  scale_y_continuous(
    labels = scales::label_number(scale = 1e-9, suffix = "B")
  )

#Viewing Trends
trend_graph <- combine_data |> group_by(report, content) |> 
  summarise(total_hours = sum(hours_viewed, na.rm = TRUE))|>
  ggplot(aes(x= report,y= total_hours,color = content, group = content)) + geom_line() +
  geom_point()
trend_graph +
  scale_y_continuous(
    labels = scales::label_number(scale = 1e-9, suffix = "B")
  ) +
  labs(
    title = "Netflix Viewing Trends",
    x = "Reporting Period",
    y = "Total Viewing Hours",
    color = "Content Type"
  ) +
  theme_minimal()

combine_data |>
  group_by(report, content) |>
  summarize(total_hours = sum(hours_viewed, na.rm = TRUE)) |>
  group_by(content) |>
  arrange(report) |>
  mutate(growth = (total_hours / first(total_hours)) - 1) |>
  ggplot(aes(x = report, y = growth,
             color = content, group = content)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  scale_y_continuous(labels = scales::label_percent()) +
  labs(
    title = "Netflix Viewing Growth",
    x = "Reporting Period",
    y = "Growth Since First Period",
    color = "Content Type"
  ) 

#Runtime vs. popularity for movies

movies |>
  filter(between(runtime_minutes, 60, 240),
         views > 0) |>
  ggplot(aes(x = runtime_minutes, y = views)) +
  geom_point(alpha = 0.1, size = 1, color = "steelblue") +
  geom_smooth() +
  scale_y_log10(
    labels = scales::label_number(
      scale_cut = scales::cut_short_scale()
    )
  ) +
  labs(
    title = "Movie Runtime vs. Popularity",
    x = "Runtime (Minutes)",
    y = "Views (Log Scale)"
  ) +
  theme_minimal()
  
#Top 10 titles
combine_data |> mutate(title = sub(" //.*", "", title)) |> filter(report == max(report)) |> arrange(desc(views)) |> head(10) |>
  ggplot(aes(x= views, y= reorder(title, views),fill=content)) +
  geom_col()+
  labs(
    title = "Top 10 Most-Viewed Netflix Titles",
    x = "Views", y = NULL,
    fill = "Content Type"
  )
  scale_x_continuous(
    labels = scales::label_number(scale = 1e-6, suffix = "M")
  )

