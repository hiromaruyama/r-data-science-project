library(tidytuesdayR)
library(dplyr)
library(ggplot2)

netflix <- tt_load("2025-07-29")

movies <- netflix[[1]]
shows <- netflix[[2]]

View(movies)
View(shows)


# Identify missing values in each column.
colSums(is.na(movies))
colSums(is.na(shows))

# Find all unique reporting periods.
unique(movies$report)
unique(shows$report)

# Find the earliest and latest release dates.
movies |> select(release_date) |> arrange(release_date)|> slice_head(n=1)
movies |> select(release_date) |> arrange(desc(release_date))|> slice_head(n=1)
## Even better:
min(movies$release_date, na.rm = TRUE)
max(movies$release_date, na.rm = TRUE)

# Find the number of unique movie titles.
movies |> summarize(total = n_distinct(title))

# Find the five most-viewed movies in the latest reporting period.
movies |>
  filter(report == "2025Jan-Jun") |>
  arrange(desc(views)) |>
  slice_head(n = 5)

# Calculate the total viewing hours for each reporting period.
movies |> group_by(report) |> summarize(total_hours = sum(hours_viewed, na.rm = TRUE))

# Most popular movies, watched
movies |>
  group_by(title) |>
  summarize(total_views = sum(views, na.rm = TRUE)) |>
  arrange(desc(total_views)) |>
  slice_head(n = 5)