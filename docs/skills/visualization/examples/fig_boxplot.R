example_dir <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1]), winslash = "/"))
source(file.path(example_dir, "_setup.R"))
# Delivery times vary more for standard shipping at the same median.
spec <- example_spec("fig_boxplot")
hours <- list(Express = c(19, 21, 22, 23, 24, 25, 26, 27, 29),
              Standard = c(4, 8, 12, 18, 24, 31, 36, 39, 44))
# Both samples fall within the 1.5 IQR fences, so the whiskers reach the extremes.
summaries <- t(vapply(hours, quantile, numeric(5), type = 7, names = FALSE))
colnames(summaries) <- c("low", "q1", "median", "q3", "high")
dat <- data.frame(service = factor(names(hours), levels = names(hours)), summaries)
spread <- dat$q3 - dat$q1
stopifnot(all(lengths(hours) == 9L), all(dat$median == 24), all(spread == c(4, 24)),
          all(dat$low >= dat$q1 - 1.5 * spread), all(dat$high <= dat$q3 + 1.5 * spread))
p <- ggplot(dat, aes(x = service, ymin = low, lower = q1, middle = median,
                     upper = q3, ymax = high)) +
  geom_boxplot(stat = "identity", width = .48, fill = brand$primary,
               colour = brand_blues[1], linewidth = .6, median.linewidth = 1.1) +
  scale_x_discrete(expand = expansion(add = .6)) +
  scale_y_continuous(limits = c(0, 48), breaks = seq(0, 48, 8),
                     expand = expansion(mult = 0)) +
  labs_pub(x = "Shipping service", y = "Delivery time (hours)")
save_figure(p, spec)
