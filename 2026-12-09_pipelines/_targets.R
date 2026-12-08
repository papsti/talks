library(targets)
library(targets)
grow_population <- function(n0, r) {
    t <- seq(0, 10)
    n0 * exp(r * t)
}
list(tarchetypes::tar_files(params_file, list.files("data/", 
    full.names = TRUE)), tar_target(params, read.csv(params_file), 
    pattern = map(params_file)), tar_target(sim, grow_population(n0 = as.numeric(params[1, 
    "n0"]), r = as.numeric(params[1, "r"])), pattern = map(params)))
