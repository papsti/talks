read_data <- function(data_file){
  (data_file
    |> read_csv(show_col_types = FALSE)
    |> filter(date >= "2023-01-01")
  )
}