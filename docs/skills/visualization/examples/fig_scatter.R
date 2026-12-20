example_dir <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1]), winslash = "/"))
source(file.path(example_dir, "_setup.R"))
# Busier stores tend to record more purchases. Each point is one store on the same day.
spec <- example_spec("fig_scatter")
dat <- data.frame(visitors = seq(12, 99, 3))
dat$purchases <- round(0.4 * dat$visitors) + c(
  1, -2, 4, 0, -3, 6, 2, -1, -5, 3, -4, 2, 7, -3, 1,
  6, -6, 0, 4, -3, 2, -5, 5, -2, 3, 0, -4, 4, -1, 2
)
stopifnot(nrow(dat) == 30L, all(dat$purchases >= 0 & dat$purchases <= 50),
          cor(dat$visitors, dat$purchases) > 0)
p <- ggplot(dat, aes(visitors, purchases)) +
  geom_point(colour = marks$primary, size = 3.2) +
  scale_x_continuous(limits = c(0, 100), breaks = seq(0, 100, 20),
                     expand = expansion(mult = c(0, .025))) +
  scale_y_continuous(limits = c(0, 50), breaks = seq(0, 50, 10),
                     expand = expansion(mult = 0)) +
  labs_pub(x = "Store visitors", y = "Purchases")
save_figure(p, spec)
