library(targets)
library(targets)
source("R/make_forecast.R")
source("R/plot_forecast.R")
tar_option_set(packages = c("readr", "dplyr", "ggplot2", "lubridate"))
list(tar_target(data, (filter(read_csv("data/case-counts.csv", 
    show_col_types = FALSE), date >= "2023-01-01"))), tar_target(sim, 
    make_forecast(data)), tar_target(plot, plot_forecast(sim)))
