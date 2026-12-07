library(targets)
library(targets)
grow_population <- function(n0, r) {
    t <- seq(0, 10)
    n0 * exp(r * t)
}
list(tar_target(params_file, "data/parameters1.csv", format = "file"), 
    tar_target(params, read.csv(params_file)), tar_target(sim, 
        grow_population(n0 = as.numeric(params[1, "n0"]), r = as.numeric(params[1, 
            "r"]))), tar_target(sim_csv, {
        out <- write.csv(sim, "results/simulation1.csv", row.names = FALSE)
        out
    }))
