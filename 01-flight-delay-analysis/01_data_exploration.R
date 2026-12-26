library(nycflights13)
library(dplyr)

data <- flights

glimpse(data)
View(data)

class(data)
dim(data)
str(data)

colSums(is.na(data))
unique(data$carrier)