make_forecast = function(data, scenario = "A"){
  n.obs = nrow(data)
  last.date = data$date[n.obs]

  n.days = switch(
    scenario,
    A = 30,
    B = 60
  )

  bind_rows(
    data,
    data.frame(
      date = seq(last.date + 1, last.date + days(n.days), by = "days"),
      count = runif(n.days,
                    min = min(data$count),
                    max = max(data$count))
    )
  )
}
