plot_forecast <- function(sim){
(ggplot(sim,
aes(x = date, y = count))
+ geom_smooth()
+ geom_point(color = 'red')
+ theme_bw(base_size = 20)
)}
