# NYC Flight Delay Analysis

## Overview
An exploratory data analysis of NYC flights in 2013
using R and the nycflights13 dataset.

## Objectives
- Explore and understand flight data using R.
- Identify airlines with the highest average delays.
- Investigate monthly and hourly delay patterns.
- Explore relationships between weather and flight delays.

## Tools & Libraries
- R
- dplyr
- ggplot2
- nycflights13
- patchwork

## Project Structure
- 01_data_exploration.R
- 02_data_manipulation.R
- 03_visualization.R
- 04_weather_analysis.R

## Skills Developed
- Data cleaning
- Data manipulation & aggregation
- Joining datasets
- Data visualization
- Exploratory data analysis

## Results/Findings:
- Frontier Airlines (F9) and ExpressJet (EV) had
  the highest average departure delays, at around
  20 minutes.

- Departure delays are strongly right-skewed, with
  most flights departing near their scheduled time
  and a small number experiencing extreme delays. (graph in 100,000)

- July had the highest average departure delay. 
 November had the lowest average departure delay.

- Flight distance shows no obivous strong
  relationship with arrival delays.

- Weather variables (temp, humidity, wind_speed, precipitation, visibility) show relatively weak relationships with departure delays. But out of all,  average delays appear to increase at higher precipitation levels.

## Visualizations

### Average Departure Delay by Airline
![Airline Delays](figures/carrier%20vs.%20avg_delay.png)

### Distribution of Departure Delays
![Delay Distribution](figures/count%20of%20departure%20delay.png)

### Distance vs. Arrival Delay
![Distance and Delay](figures/distance%20vs.%20arrival%20delay.png)

### Monthly Average Departure Delay
![Monthly Delays](figures/month%20vs.%20avg_delay.png)

### Weather vs. Departure Delay
![Weather Analysis](figures/weather%20vs.%20departure%20delay.png)
