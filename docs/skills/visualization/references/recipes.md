# Recipes

Copy-pasteable code for common figures. Assumes the [shared setup](../SKILL.md#4-setup) is loaded, including `theme_pub.R`, the `brand` palette, and the chosen `label_pt` in points. Text follows [rule 6](../SKILL.md#1-standards); mark weights below are starting values for compact manuscript panels unless stated otherwise. Adjust them together for larger placements.

For complete runnable examples and their rendered PDFs, use the [visual gallery](../guidance/gallery.md). This file supplies reusable fragments and additional patterns; the gallery scripts own the complete teaching examples.

## Contents

1. [Figure specification, PDF export, and QA](#figure-specification-pdf-export-and-qa)
2. [Sorting categorical axes](#sorting-categorical-axes)
3. [Subject-anchored rank ramp](#subject-anchored-rank-ramp)
4. [Thinning dense axes](#thinning-dense-axes)
5. [Date axes](#date-axes--format-and-cadence)
6. [Value-axis limits](#value-axis-limits)
7. [Axis number formatting](#axis-text--number-formatting)
8. [Direct line annotation](#direct-line-annotation)
9. [Multi-series lines](#multi-series-lines--redundant-shape-per-series)
10. [Coefficient and event-study plots](#coefficient--event-study-plot)
11. [Time trends with model fits](#time-trend-with-overlaid-fits-raw--models--ci)
12. [Designed event lines](#designed-event-line)
13. [Layer-and-highlight](#layer-and-highlight)
14. [Distribution comparisons](#distribution-comparisons-ridge-plot)
15. [Joint quantile grid](#joint-quantile-grid)

## Joint quantile grid

Consider this optional diagnostic for overlap between two ranked variables and concentration of activity. Inspiration: [Winkler et al. (2026), Figure 3](https://link.springer.com/article/10.1007/s11129-026-09312-2/figures/3), which crosses Spotify-stream and TikTok-creation deciles. Adapt the construction to the question; 10×10 is not mandatory.

- **Define bins.** Use one record per intended unit and a stated measurement window. Bin each variable separately over the same reference sample, then cross the two marginal classifications. Choose 3×3 (tertiles), 5×5 (quintiles), 10×10 (deciles), or another resolution supported by occupancy and placement size. These are rank intervals, not equal-width intervals in original units; equal marginal counts do not imply equally populated cells.
- **Handle ties and comparisons.** Preserve ties with documented cutpoints, accepting fewer or uneven bins; consider a separate zero category for a large zero mass. Do not silently split equal values to force the requested grid. Report missing/excluded units. For comparable groups or periods, use common reference cutpoints; for baseline-defined treatment heterogeneity, construct and freeze bins before treatment.
- **Choose the cell statistic.** Observation share is `n_cell / N`; activity share is `sum(z_in_cell) / sum(z_in_sample)` for a named nonnegative measure with a positive total. State weights and the denominator. Row/column percentages answer different, conditional questions and must be labeled accordingly. Retain counts alongside activity shares; use separate panels for different measures.
- **Draw and label.** Pre-aggregate, then use `geom_tile()` with a sequential magnitude palette or a bubble matrix with area proportional to the statistic (`scale_size_area()`). Keep axes ordered low to high. Use readable percentages in cells where feasible; a compact color/size key is allowed when needed to decode magnitude. Distinguish empty cells, missing values, and rounded near-zero shares. Reduce bin count if labels crowd; do not shrink text to force 100 cells.
- **Check.** Save cutpoints and the cell summary. Verify counts reconcile and unconditional shares sum to 100% before rounding. Inspect at placement size. Describe where units and activity concentrate; this descriptive plot does not establish a treatment effect.

## Figure specification, PDF export, and QA

Declare export geometry and intended placement width before constructing the plot. `figure_spec()` blocks export/placement mismatches above 10%; `save_figure()` writes only a publication PDF with a white background. Saving does not certify the layout: open the saved PDF at placement size and inspect the rebuilt report PDF when TeX is the destination.

```r
spec <- figure_spec(
  stem = "figures/fig_referral_share",
  width = 4.5, height = 3.3,
  placement_width = 4.5
)

p <- ggplot(df, aes(x = source, y = share)) +
  geom_col(width = 0.75, fill = brand$primary) +
  labs_pub(x = "Referral source category",
           y = "Average referral share (%)")

paths <- save_figure(p, spec)
# Open paths[["pdf"]] with a PDF-viewing or rendering tool at 4.5 in.
# If raster inspection is needed, render the saved PDF to
# <project-root>/exploratory/previews/fig_referral_share-qa.png.
# Keep /exploratory/previews/ in the project's .gitignore.
```

`labs_pub()` wraps x titles at 32 characters and y titles at 26 by default; override `x_width` or `y_width` only when the rendered artifact shows a better break. For right-side direct labels, reserve both kinds of space:

```r
p +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.18))) +
  theme_pub(gutter = "right", base_size = label_pt)
```

The scale expansion creates a data-space label rail; the gutter profile adds device-edge clearance. Tune both to the actual labels, reducing unused space. Neither replaces opening and inspecting the saved artifact.

### LaTeX figure

This example uses `graphicx` to include the PDF at its declared width, `caption` for the caption format and spacing, and `setspace` for the single-spaced note. In a 12 pt report, `\footnotesize` sets the note in 10 pt. Follow the template's requirements when supplied. [Caption package manual](https://tug.ctan.org/macros/latex/contrib/caption/caption.pdf#page=14)

```latex
\begin{figure}[t]
  \centering
  \captionsetup{position=top,font=normalsize,labelfont=bf,textfont=normalfont}
  \caption{Average referral share by source category}
  \label{fig:referral-share}
  \begin{minipage}{4.5in}
    \includegraphics[width=\linewidth]{fig_referral_share.pdf}\par
    \smallskip
    {\setstretch{1}\footnotesize\raggedright\textit{Notes:} <Averaging unit, denominator, sample, and source.>\par}
  \end{minipage}
\end{figure}
```

Fill the note with applicable details from the analysis. For a text-width note, put the note in a `\linewidth` minipage after the plot's minipage inside the same float. Follow the [title and panel hierarchy](annotations.md#exhibit-titles-and-latex-panels) for combined figures.

Inspect the rebuilt report PDF. Generate every report panel as its own script and PDF. Combine panels in LaTeX under one figure number only when they jointly establish one argument and use compatible units, populations, and denominators; otherwise place them in separate floats. Keep panel subtitles, letters, and the shared caption in LaTeX rather than baking them into the image files.

## Sorting categorical axes

Keep category names on one line using the [axis-text fitting guidance](annotations.md#axis-titles-and-tick-labels). For horizontal bars and dots, choose height from category count and the space needed by row annotations. Aim for comparable physical row spacing across related panels, allowing different heights for different counts. Start with bars occupying 70–80% of each row; extra height should serve crowded content, not stretch a short list. Reposition or locally accommodate an isolated multiline annotation instead of expanding every row.

```r
# Illustrative geometry for 9 pt labels; tune after inspecting at placement size.
row_height <- 0.22                         # inches per category
axis_space <- 0.7                          # titles, ticks, and outer padding
spec <- figure_spec(
  "figures/fig_category_share", width = 3.25,
  height = axis_space + n_distinct(df$domain) * row_height,
  placement_width = 3.25
)

p <- df |>
  mutate(domain = fct_reorder(domain, share)) |>
  ggplot(aes(x = share, y = domain)) +
  geom_col(width = 0.75, fill = brand$primary) +
  scale_x_continuous(labels = label_percent(accuracy = 1),
                     expand = expansion(mult = c(0, 0.05))) +
  scale_y_discrete(expand = expansion(add = 0.5)) +
  labs(x = "Referral share", y = NULL)

save_figure(p, spec)
```

For example, six and eleven categories should retain comparable row spacing rather than equal total height. This formula is an initial estimate: title wrapping, facet strips, and annotations change the required space. Align quantitative axes and plot widths in the assembled figure, using common value limits for direct magnitude comparisons. Use `facet_wrap()` only when the facets constitute one small-multiple encoding over a shared variable; otherwise follow the [standalone-panel assembly rules](../SKILL.md#7-output).

## Subject-anchored rank ramp

When the whole figure is about one subject and bars are shaded by rank (tertiles, quantiles, ordered bins), build the ramp from that subject's identity hue so the value shading matches its categorical colour elsewhere. `subject_ramp()` (`theme_pub.R`) returns dark = high, drop-in for `brand_blues`. Use only for *rank* on a *single* subject — precise magnitude stays viridis, multi-subject value figures stay on one neutral ramp (SKILL.md §5).

```r
subject_hex <- "#2251FF"   # this subject's fixed identity colour (subject_palette)

df |>
  mutate(domain = fct_reorder(domain, share),
         bin    = cut(share, breaks = 3, labels = c("low", "mid", "high"))) |>
  ggplot(aes(x = share, y = domain, fill = bin)) +
  geom_col(width = 0.75, colour = NA) +
  scale_fill_manual(values = rev(subject_ramp(subject_hex, 3))) +  # high bin = darkest
  scale_x_continuous(labels = label_percent(accuracy = 1),
                     expand = expansion(mult = c(0, 0.05))) +
  guides(fill = "none") +                       # bins are self-evident from order
  labs(x = "Referral share", y = NULL)

# Continuous value instead of discrete bins:
#   scale_fill_gradientn(colours = rev(subject_ramp(subject_hex)))
```

`colorspace` must be installed (`subject_ramp` calls it namespaced). If a bin legend is genuinely needed, drop the `guides(fill = "none")` and label it; usually the sort order already conveys rank.

## Thinning dense axes

```r
scale_x_date(date_breaks = "3 months", date_labels = "%Y-%m",
             expand = expansion(mult = c(0.02, 0.05)))
scale_x_date(date_breaks = "5 years", date_labels = "%Y")
scale_x_continuous(breaks = scales::pretty_breaks(n = 6))
```

Thin numeric/date ticks while retaining categorical labels needed to identify each bar or point. Fit those labels and size their rows using [sorting categorical axes](#sorting-categorical-axes).

## Date axes — format and cadence

Default to ISO `%Y-%m` (`2024-12`) — fixed-width, 7 chars, no ambiguity. Avoid `Dec 2024` (variable width: May vs. September) and `2024/12` (reads less like a date). Target **5–7 labels across the full x-range**:

```r
# ≤ 1.5 years
scale_x_date(date_breaks = "2 months", date_labels = "%Y-%m",
             expand = expansion(mult = c(0.02, 0.05)))

# 1.5–4 years (quarterly — aligns to fiscal Qs)
scale_x_date(date_breaks = "3 months", date_labels = "%Y-%m")

# 4–8 years
scale_x_date(date_breaks = "6 months", date_labels = "%Y-%m")

# > 8 years
scale_x_date(date_breaks = "2 years",  date_labels = "%Y")
```

**Two-row labels** — month on row 1, year on row 2 — buy ~30% more label density without rotation. Repeat the year only at January; leave it blank in other months so the eye doesn't see "2024" stacked twelve times:

```r
two_row_date <- function(x) {
  ifelse(format(x, "%m") == "01" | seq_along(x) == 1,
         format(x, "%b\n%Y"),
         format(x, "%b"))
}

scale_x_date(date_breaks = "1 month", labels = two_row_date,
             expand = expansion(mult = c(0.02, 0.05)))
```

**Tilted dense labels — fit ~3× more breaks.** When you want a tighter cadence than the table allows (every 2 months on a 4-year panel, monthly on an 18-month panel), tilt the labels 30°. Dates are short and standardized, so the tilt reads fine — this is the publication standard for time-series x-axes (see rule 4 for why prose is different):

```r
# Every 2 months on a 2-4 year panel, tilted 30°
scale_x_date(date_breaks = "2 months", date_labels = "%Y-%m",
             expand = expansion(mult = c(0.02, 0.05)))
+ theme(axis.text.x = element_text(angle = 30, hjust = 1,
                                   margin = margin(t = 6)))
```

`hjust = 1` right-anchors the label so its end sits under the tick mark; `margin(t = 6)` adds breathing room between the rotated text and the axis line. If labels still feel crowded after tilting, escalate to two-row labels rather than going steeper than 30°.

For numeric-year axes (`2018, 2019, …`), use `scales::pretty_breaks(n = 6)` and let ggplot pick.

## Value-axis limits

Follow [rule 3](../SKILL.md#1-standards): start nonnegative value axes at zero and choose the upper limit from the plotted values, with modest headroom and readable ticks. Inspect interval endpoints and annotation positions before fixing limits so nothing is clipped or dropped. Round the upper limit when it improves readability; a fixed padding percentage is not required. Full theoretical ranges can leave excessive empty space, so bounded measures use the same flexible approach.

For percentages stored as proportions between 0.20 and 0.30, an appropriate example is a 0–40% axis:

```r
scale_y_continuous(
  limits = c(0, 0.40),
  breaks = seq(0, 0.40, by = 0.10),
  labels = label_percent(accuracy = 1),
  expand = expansion(mult = c(0, 0))
)
```

Here the chosen limit already supplies headroom. Adapt it to the actual maximum, including uncertainty; 40% is an example, not a default cap. For percentages stored on a 0–100 scale, use limits `c(0, 40)`, breaks `seq(0, 40, by = 10)`, and `label_percent(scale = 1, accuracy = 1)`. For ordinary values from 20 to 30, use the same 0–40 limits and breaks with number labels. Use `scale_x_continuous()` when the value axis is horizontal.

When the plotted range includes negative values or interval endpoints, allow modest headroom below the minimum as well as above the maximum. For values ranging from −20 to 30, limits of −30 and 40 with ticks every 10 are appropriate:

```r
scale_y_continuous(
  limits = c(-30, 40),
  breaks = seq(-30, 40, by = 10),
  expand = expansion(mult = c(0, 0))
)
```

Limits need not be symmetric around zero. Choose them from the full plotted range, including uncertainty; estimated effects also include zero. If interval endpoints extend beyond the example range, adjust the limits to retain them with headroom.

## Axis text — number formatting

Keep tick labels short and fixed-width — format with `scales::label_*`, never raw digit strings or scientific-notation tofu (`1e+05`). Pick by what the number is (SKILL.md rule 10, "Axis text"):

```r
scale_y_continuous(labels = label_percent(accuracy = 1))            # 0.42  -> 42%
scale_y_continuous(labels = label_dollar())                         # 1500  -> $1,500
scale_y_continuous(labels = label_number(scale_cut = cut_short_scale()))  # 1.2e6 -> 1.2M
scale_y_continuous(labels = label_comma())                          # 1500000 -> 1,500,000
```

`cut_short_scale()` gives k / M / bn suffixes — use it whenever values run past ~10,000 so the axis doesn't show long digit strings or `2e+05`. Axis *titles* carry the unit in parentheses (`Daily visits (thousands)`), so don't repeat it on every tick.

## Direct line annotation

```r
labels <- df |> group_by(group) |> slice_max(year, n = 1) |> ungroup()

ggplot(df, aes(x = year, y = outcome, colour = group)) +
  geom_line(linewidth = 0.8) +
  geom_text_repel(
    data = labels, aes(label = group),
    hjust = 0, nudge_x = 0.2, direction = "y",
    segment.colour = NA, size = label_pt / ggplot2::.pt, family = "Newsreader"
  ) +
  scale_y_continuous(labels = label_percent(accuracy = 1)) +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.15))) +
  labs_pub(x = "Calendar year", y = "Average outcome value (%)") +
  theme_pub(gutter = "right", base_size = label_pt)
```

## Multi-series lines — redundant shape per series

3–5 equal-weight series, each its own colored line, with a redundant shape so the figure survives grayscale / colorblindness and reads where lines cross. `shape` and `fill` map to the **same** variable as the line `colour` (SKILL.md §5); shape rides redundant on color and so doesn't spend the channel budget. `brand_shapes <- c(21, 24, 22, 23, 25)` comes from `theme_pub.R`.

```r
pal <- setNames(series_palette(3), c("A", "B", "C"))

labels <- df |> group_by(group) |> slice_max(month, n = 1) |> ungroup()

ggplot(df, aes(x = month, y = value, colour = group)) +
  geom_line(linewidth = 0.8) +                             # sparse series
  geom_point(aes(fill = group, shape = group),
             size = 2.5, stroke = 0.4, colour = "white") + # white halo
  geom_text_repel(data = labels, aes(label = group),
                  hjust = 0, nudge_x = 0.2, direction = "y",
                  segment.colour = NA, size = label_pt / ggplot2::.pt,
                  family = "Newsreader") +
  scale_colour_manual(values = pal) +
  scale_fill_manual(values   = pal) +
  scale_shape_manual(values  = brand_shapes) +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.15))) +
  labs_pub(x = "Calendar month", y = "Average outcome value (units)") +
  theme_pub(gutter = "right", base_size = label_pt)
```

The white `colour` on `geom_point` haloes each filled marker so it stays crisp sitting on its own line and at crossings. Endpoint labels (rule 4) still name every series — the shape is a redundant aid, not a substitute for the label.

**Dense data — thin the markers and lighten the weight.** Judge density at the actual placement; cadence alone does not determine crowding. Start with `size = 2`, `linewidth = 0.6` for a compact panel. Keep `geom_line` on the full series; this example feeds `geom_point` every fourth observation plus each series' last point:

```r
mk <- df |>
  arrange(group, month) |>
  group_by(group) |>
  filter(row_number() %% 4 == 1 | row_number() == n()) |>
  ungroup()

  geom_line(data = df, linewidth = 0.6) +                 # full line, lighter (dense)
  geom_point(data = mk, aes(fill = group, shape = group),
             size = 2, stroke = 0.4, colour = "white") +   # thinned markers
```

If thinned markers still crowd, omit them and distinguish series by color plus linetype (see "Time trend with overlaid fits"), or facet.

## Coefficient / event-study plot

**Default: fine dots and individual confidence intervals.** This is a house-style starting point; connecting estimates at discrete event times is also valid. Use consistent design criteria across related outcomes and specifications. Horizontal coefficient plots use the same mark hierarchy, with intervals along x.

For horizontal forests, follow the [coefficient and heterogeneity wording](annotations.md#coefficient-and-heterogeneity-plots): identify the outcome, effect scale, and row-comparison dimension. Do not copy the event-study axis convention indiscriminately into other coefficient plots.

Follow [event-study axis wording and normalization](annotations.md#event-study-axes). The example assumes monthly event time, first treatment at 0, employment effects and interval endpoints already expressed in percentage points, and a single omitted month −1. `es` contains only estimated periods. Substitute the source's actual event, scale, and base-period scheme; do not relabel raw coefficients without converting them.

```r
ink <- brand_blues[1]  # deep navy; use an existing subject color when applicable

ggplot(es, aes(x = period, y = coef)) +
  geom_hline(yintercept = 0, colour = "grey65", linewidth = 0.4) +
  # Boundary between last untreated month (-1) and first treated month (0).
  geom_vline(xintercept = -0.5, linetype = "dashed",
             colour = "grey65", linewidth = 0.4) +
  geom_errorbar(aes(ymin = lo, ymax = hi), width = 0.18,
                colour = ink, linewidth = 0.65) +
  geom_point(size = 2.6, colour = ink) +
  # Normalization only: hollow point, no estimated interval.
  annotate("point", x = -1, y = 0, shape = 21, fill = "white",
           colour = ink, size = 2.6, stroke = 0.65) +
  labs_pub(x = "Months relative to first treatment",
           y = "Employment") +
  theme_pub(style = "estimate", base_size = label_pt)
```

**Size at the actual placement.** These starting weights suit a full-width figure around 7.2 inches: points 2.6, intervals 0.65, references 0.4 in ggplot units. For compact panels, start nearer 2, 0.4, and 0.25 respectively. The estimate theme supplies quieter axes at the chosen text size. Keep reference lines gray and subordinate. Short caps or uncapped `geom_linerange()` are both acceptable; cap width is in time-axis units, so adapt it to period spacing. Retain all estimated points and intervals; thin axis ticks, not estimates. Inspect the saved result at placement size.

**Preserve the inference.** Include zero and every interval endpoint. A normalized reference marker has no estimated interval; do not create one or assume every design uses month −1. Put the actual reference scheme, confidence level, coverage and clustering in the note. Multiple series need consistent color/shape identities and, if needed, modest horizontal offsets that preserve period identity or separate panels.

**Connecting lines are optional.** They can help make an abrupt change, a turning point, or the separation between overlapping paths easier to read. Judge the saved figure at placement size: choose line weight to suit point spacing, series density and visual emphasis, while keeping estimates and intervals legible. Neither thin nor heavy lines are universally required. If adding connectors, apply them consistently within each comparable path rather than only to selected large jumps. Break them across missing periods or incomparable bins; join estimates without fitting a smoother.

**Uncertainty is a separate choice.** A connecting line can accompany individual intervals; it does not require a ribbon. A ribbon may be used when it makes uncertainty easier to read, with its interpretation stated in the note. For discrete estimates, shading between periods is a visual connection, not additional estimates. Preserve the supplied interval endpoints and coverage: shading does not turn pointwise intervals into a simultaneous band.

These choices follow the distinction between individual values and connected paths in [Wilke's time-series guidance](https://clauswilke.com/dataviz/time-series.html). Both event-study styles are supported by the [fect plotting documentation](https://yiqingxu.org/packages/fect/11-plots.html). Our dot default and mark weights express the user's preferred style, not a universal ranking of the two displays.

Export at the intended placement width using `figure_spec()`; 7.2 inches is an example, not a required canvas. Do not shrink a larger PDF into a narrow column to make its marks look finer. Keep the 10% width tolerance and inspect the placed result.

## Time trend with overlaid fits (raw + models + CI)

Three weights: raw series in `brand$dark` at `linewidth = 0.4` (reference); fitted lines distinguished primarily by **linetype** (so the figure reads in grayscale), secondary by hue, at `linewidth = 0.8` (smooth fits carry no markers); one CI ribbon for the primary fit (`fill = "grey70", alpha = 0.25`).

```r
ggplot(df, aes(x = year, y = value)) +
  geom_ribbon(data = filter(df, series == "loess"),
              aes(ymin = lo, ymax = hi),
              fill = "grey70", alpha = 0.25, colour = NA) +
  geom_line(data = filter(df, series == "raw"),
            colour = brand$dark, linewidth = 0.4) +
  geom_line(data = filter(df, series != "raw"),
            aes(linetype = series, colour = series),
            linewidth = 0.8) +
  scale_linetype_manual(values = c(linear = "dashed",
                                   loess  = "solid",
                                   poly   = "dotted")) +
  scale_colour_manual(values = setNames(series_palette(3), c("linear", "loess", "poly"))) +
  geom_text_repel(
    data = filter(df, series != "raw") |>
             group_by(series) |> slice_max(year, n = 1),
    aes(label = series, colour = series),
    hjust = 0, nudge_x = 1, direction = "y",
    segment.colour = NA, size = label_pt / ggplot2::.pt, family = "Newsreader"
  ) +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.15))) +
  labs_pub(x = "Calendar year", y = "Average outcome value (units)") +
  theme_pub(gutter = "right", base_size = label_pt)
```

## Designed event line

A vertical event line goes from "engineering schematic" to "designed annotation" by combining four moves: a short dashed segment that dies inside the data field (not a full-panel rule), a crimson drop-pin at the top, a rotated label hanging off the pin, and a faint tint over the post-event region. The reader sees "something changed here" before reading the label.

```r
# Inputs you set per figure
ev      <- as.Date("2024-03-15")    # the event x-position
y_min   <- 0                         # bottom of plotting region for the segment
y_top   <- max(df$y) * 0.92          # segment ends below the data peak
y_label <- max(df$y) * 0.95          # where the rotated label sits

ggplot(df, aes(x = date, y = y)) +

  # 1. Tinted post-event region — silent context, alpha so it doesn't dominate
  annotate("rect",
           xmin = ev, xmax = max(df$date),
           ymin = -Inf, ymax = Inf,
           fill = brand$accent, alpha = 0.06) +

  # 2. Short dashed segment, dies before the top axis
  annotate("segment",
           x = ev, xend = ev, y = y_min, yend = y_top,
           colour = brand$accent, linewidth = 0.4,
           linetype = "dashed") +

  # 3. Drop-pin at the top of the segment
  annotate("point",
           x = ev, y = y_top,
           shape = 21, size = 2,
           fill = brand$accent, colour = "white", stroke = 0.4) +

  # 4. Rotated label hanging off the pin.
  # angle = 90 (NOT -90 or 270) — text reads bottom-to-top, head tilts LEFT.
  # hjust = 1 puts the END of the label at y_label, so the text hangs
  # downward from the pin and the reader's eye runs UP toward the event.
  annotate("text",
           x = ev, y = y_label,
           label = "Policy enacted, 2024-03",
           angle = 90, hjust = 1, vjust = -0.4,
           size = label_pt / ggplot2::.pt, family = "Newsreader",
           colour = "grey30") +

  # Data on top of all of the above
  geom_line(linewidth = 0.8, colour = marks$primary) +

  labs(x = "Date", y = "Outcome")
```

Variations:

- **Multiple events.** Use `grey40` for all event lines and let the rotated labels carry the distinction. Reserve `brand$accent` for the single event that matters most.
- **Date range, not a point.** Replace the `segment` with a wider `annotate("rect", xmin = start, xmax = end, ...)` at low alpha; drop the pin; label the range above the rect.
- **Bottom anchor.** If the data peaks at the top, anchor the pin at the bottom instead (`y = y_min`) with `vjust = 1.4` so the label hangs below.
- **No tint.** If the post-event region runs off the panel or there's no meaningful "after," omit the `rect` — keep the dashed segment + pin + label alone.

The "dies before the top axis" trick is what most people miss. A full-height `geom_vline` reads as a chart axis, not as data context.

## Layer-and-highlight

Use the [emphasis hierarchy](palettes.md#emphasis-hierarchy) and [selective-label rules](annotations.md#direct-label-coverage). Keep all observations; choose individual labels for relevance. Use a project subject color in place of `emphasis$focal` when already assigned.

For many trajectories, label focal subjects and required comparators, and identify the remaining context collectively in the caption. This example assumes one focal platform; `required_comparators` is an explicit set from the figure brief, possibly empty.

```r
focal <- "ChatGPT"
required_comparators <- character(0)
focal_colour <- emphasis$focal  # use the existing project mapping when present

endpoints <- df |>
  filter(platform %in% c(focal, required_comparators)) |>
  group_by(platform) |>
  slice_max(week, n = 1, with_ties = FALSE) |>
  ungroup() |>
  mutate(label_colour = ifelse(platform %in% focal,
                               focal_colour, emphasis$summary))

p <- ggplot(df, aes(week, visits, group = platform)) +
  geom_line(data = filter(df, !platform %in% c(focal, required_comparators)),
            colour = emphasis$context, linewidth = 0.5) +
  geom_line(data = filter(df, platform %in% required_comparators),
            colour = emphasis$comparison, linewidth = 0.8, linetype = "dashed") +
  geom_line(data = filter(df, platform %in% focal),
            colour = focal_colour, linewidth = 1.2) +
  geom_text_repel(
    data = endpoints, aes(label = platform, colour = label_colour),
    size = label_pt / ggplot2::.pt, family = "Newsreader",
    hjust = 0, nudge_x = 1, direction = "y", max.overlaps = Inf,
    segment.colour = emphasis$comparison, min.segment.length = 0
  ) +
  scale_colour_identity() +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.22))) +
  labs_pub(x = "Observation week", y = "Weekly platform visits (thousands)") +
  theme_pub(gutter = "right", base_size = label_pt)
```

For dense scatterplots, use smaller marks and label only the selected observations. Here `df` has `x`, `y`, `subject`, an evidence-based `role` (`context`, `comparison`, or `focal`), and `show_label` chosen by the brief. Use only the roles actually present. Supply substantive axis titles and identify the actual groups in the caption or with direct group annotations.

```r
role_colours <- unlist(emphasis[c("context", "comparison", "focal")])
plot_data <- df |>
  mutate(role = factor(role, levels = names(role_colours))) |>
  arrange(role)  # focal points drawn last

p <- ggplot(plot_data, aes(x, y)) +
  geom_point(aes(colour = role, shape = role), size = 2.8) +
  geom_text_repel(
    data = filter(plot_data, show_label), aes(label = subject),
    colour = emphasis$summary, size = label_pt / ggplot2::.pt,
    family = "Newsreader", max.overlaps = Inf,
    min.segment.length = 0, segment.colour = emphasis$comparison
  ) +
  scale_colour_manual(values = role_colours) +
  scale_shape_manual(values = c(context = 16, comparison = 16, focal = 17)) +
  theme_pub(base_size = label_pt)
```

The focal triangle preserves its distinction from gray comparison points in grayscale. If context and comparison also need to be distinguished individually, assign them different shapes too. Add a fitted line or interval only from the prepared analysis; style the overall summary with `emphasis$summary`. Inspect density, label selection, group identification, and contrast at final placement. Keep horizontal labels by default; facet when required individual identities cannot fit.

## Distribution comparisons (ridge plot)

```r
library(ggridges)

df |>
  mutate(group = fct_reorder(group, value, median)) |>
  ggplot(aes(x = value, y = group, fill = group)) +
  geom_density_ridges(alpha = 0.7, scale = 1.0,
                      rel_min_height = 0.01, colour = "white") +
  scale_fill_manual(
    values = colorRampPalette(brand_blues)(n_distinct(df$group))
  ) +
  labs(x = "Value", y = NULL) +
  guides(fill = "none")
```
