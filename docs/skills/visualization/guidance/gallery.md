---
title: Scientific figure gallery
permalink: /skills/visualization/gallery/
---

# Scientific figure gallery

Each example uses invented data to show one pattern. Look at the figure for five seconds, then compare your first impression with the sentence below it. Each PDF comes with a runnable R script.

## Scatterplot

[R source](../examples/fig_scatter.R) · [PDF](../examples/fig_scatter.pdf)

<object data="../examples/fig_scatter.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_scatter.pdf">Open scatterplot PDF</a></object>

**Stores with more visitors tend to record more purchases.** Each point represents one store on the same day. The 30 points show both the upward trend and the variation among stores with similar visitor counts.

## Bar chart

Start with the [vertical bar recipe](../references/recipes.md#sorting-categorical-axes). The horizontal example below shows how to place long category names beside the bars when space on the x-axis is tight.

[R source](../examples/fig_grouped_comparison.R) · [PDF](../examples/fig_grouped_comparison.pdf)

<object data="../examples/fig_grouped_comparison.pdf" type="application/pdf" width="100%" height="470"><a href="../examples/fig_grouped_comparison.pdf">Open bar chart PDF</a></object>

**Manufacturing has the largest gap in both regions.** Each bar shows the difference in mean orders per firm between the program and comparison groups. A common sector order makes the two regions easy to compare.

## Box plots

[R source](../examples/fig_boxplot.R) · [PDF](../examples/fig_boxplot.pdf)

<object data="../examples/fig_boxplot.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_boxplot.pdf">Open box plots PDF</a></object>

**Standard shipping times vary more than express shipping times, even though both medians are 24 hours.** Each service has nine deliveries. The boxes span the middle half of delivery times. The lines inside mark the medians. All observations fall within 1.5 interquartile ranges of the box, so the whiskers reach the minimum and maximum.

## Histogram

[R source](../examples/fig_histogram.R) · [PDF](../examples/fig_histogram.pdf)

<object data="../examples/fig_histogram.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_histogram.pdf">Open histogram PDF</a></object>

**Wait times peak at 10 to 15 minutes and taper off toward 50 minutes.** The bars group 80 customers into five-minute bins. Each bin includes its lower bound and excludes its upper bound.

## Line chart

[R source](../examples/fig_time_series.R) · [PDF](../examples/fig_time_series.pdf)

<object data="../examples/fig_time_series.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_time_series.pdf">Open line chart PDF</a></object>

**The gap in orders per firm widens over six months.** Each line follows one group’s monthly mean. Endpoint labels identify the groups, and distinct markers and line patterns keep them legible in grayscale.

## Heatmap

[R source](../examples/fig_heatmap.R) · [PDF](../examples/fig_heatmap.pdf)

<object data="../examples/fig_heatmap.pdf" type="application/pdf" width="100%" height="520"><a href="../examples/fig_heatmap.pdf">Open heatmap PDF</a></object>

**Usage and spending fall in the same rank for 63% of observations.** The three diagonal cells show the shares in matching ranks. Lighter cells indicate larger shares. The nine cells sum to 100%.

## Event study

[R source](../examples/fig_event_study.R) · [PDF](../examples/fig_event_study.pdf)

<object data="../examples/fig_event_study.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_event_study.pdf">Open event study PDF</a></object>

**Employment estimates hover around zero before adoption and rise afterward.** Dots show monthly estimates in percentage points. Vertical bars show illustrative intervals. The hollow point marks the reference month, and the dashed line separates pre-adoption and post-adoption months.

## Forest plot

[R source](../examples/fig_coefficients.R) · [PDF](../examples/fig_coefficients.pdf)

<object data="../examples/fig_coefficients.pdf" type="application/pdf" width="100%" height="440"><a href="../examples/fig_coefficients.pdf">Open forest plot PDF</a></object>

**New firms have the largest estimated employment effect.** Each row shows one subgroup’s estimate and illustrative interval in percentage points. The common scale lets readers compare magnitudes and uncertainty across groups.

## Run and adapt

Run `Rscript path/to/examples/fig_scatter.R` or any other `fig_*.R` from any directory. Each script checks its data and writes one PDF beside the source. Install `ggplot2`, `sysfonts`, `showtext`, `curl` and `jsonlite`. The shared [_setup.R](../examples/_setup.R) loads [theme_pub.R](../scripts/theme_pub.R) and downloads Lora and Newsreader from Google Fonts. On Windows, use a UTF-8 locale for paths containing non-ASCII characters.

The examples use a 7.2-inch width. Open the PDFs at actual size for inspection. For compact manuscript panels, adapt the export width, text size and row spacing to the intended placement under [rules 6 and 13](../SKILL.md#1-standards).

Replace the invented data with the prepared data for your question. Revise the labels and note to match. Keep the takeaway and figure notes outside the artwork.

## Where the rules live

- [Visualization entrypoint](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/SKILL.md): plotting standards and final-size acceptance.
- [Recipes](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/references/recipes.md): reusable code patterns beyond these complete examples.
- [Annotations](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/references/annotations.md) and [palettes](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/references/palettes.md): detailed labeling and color choices.
- [Figure review](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/guidance/figure-review.md): planning, reference selection, and revision order.
