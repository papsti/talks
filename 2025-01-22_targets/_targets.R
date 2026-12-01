library(targets)
library(targets)
source("R/read_data.R")
source("R/make_forecast.R")
source("R/plot_forecast.R")
tar_option_set(packages = c("readr", "dplyr", "ggplot2", "lubridate"))
list(tar_target(data, read_data("data/case-counts.csv")), tar_target(sim, 
    make_forecast(data)), tar_target(plot, plot_forecast(sim)))
