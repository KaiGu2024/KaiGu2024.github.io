example_dir <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1]), winslash = "/"))
source(file.path(example_dir, "_setup.R"))
# Most waits are short, with a long right tail. Each bin includes its lower bound.
spec <- example_spec("fig_histogram")
dat <- data.frame(start = seq(0, 45, 5), end = seq(5, 50, 5),
                  customers = c(3, 10, 24, 17, 10, 6, 4, 3, 2, 1))
stopifnot(sum(dat$customers) == 80, dat$start[which.max(dat$customers)] == 10,
          all(dat$end - dat$start == 5), all(head(dat$end, -1) == tail(dat$start, -1)))
p <- ggplot(dat, aes(xmin = start, xmax = end, ymin = 0, ymax = customers)) +
  geom_rect(fill = brand$primary, colour = "white", linewidth = .3) +
  scale_x_continuous(limits = c(0, 50), breaks = seq(0, 50, 10),
                     expand = expansion(mult = 0)) +
  scale_y_continuous(limits = c(0, 25), breaks = seq(0, 25, 5),
                     expand = expansion(mult = 0)) +
  labs_pub(x = "Wait time (minutes)", y = "Customers")
save_figure(p, spec)
