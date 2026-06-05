# Layout and Subplots Reference

Use this reference when one figure contains multiple panels, facets, subplots, small multiples, dashboards, or combined charts.

## 1. Principle

A multi-panel figure should make comparison easier, not just pack many charts onto one canvas.

Use subplots when:

- The panels answer one shared question.
- The same variable, metric, scale, or grouping is repeated across panels.
- Side-by-side comparison is important.
- A combined view is more efficient than opening many separate figures.

Split into separate figures when:

- Panels answer unrelated questions.
- Axis scales, units, or legends differ so much that comparison becomes confusing.
- More than 12 panels would be needed for a report figure.
- Text becomes unreadable at the intended output size.

## 2. Grid Choice

Choose a grid that supports scanning:

- 2 panels: `1 x 2` for comparison; `2 x 1` when labels are long or time series need width.
- 3 panels: `1 x 3` if each panel is simple; otherwise `3 x 1` or split.
- 4 panels: `2 x 2`.
- 5-6 panels: `2 x 3` or `3 x 2`; prefer wider layouts for short labels and taller layouts for long labels.
- 7-9 panels: `3 x 3` only if panels are simple and text remains readable.
- 10-12 panels: `3 x 4` or `4 x 3`; use only for small multiples, not dense charts.
- More than 12 panels: facet interactively, paginate, filter top categories, or create separate figures.

Keep the reading order natural: left-to-right, then top-to-bottom for English/Vietnamese reports.

## 3. Figure Size

Choose size from the number of panels and label density.

Static report figures:

- Single simple chart: `(8, 5)`.
- Single chart with long labels or many categories: `(10, 6)` or `(12, 7)`.
- 2 subplots side-by-side: `(12, 5)` to `(14, 6)`.
- 2 subplots stacked: `(8, 8)` to `(10, 9)`.
- 2 x 2 grid: `(12, 9)` to `(14, 10)`.
- 2 x 3 or 3 x 2 grid: `(15, 9)` to `(16, 11)`.
- 3 x 3 grid: `(16, 12)` to `(18, 14)`.

Sizing rule of thumb:

- Allocate at least 4-5 inches of width for each dense subplot.
- Allocate at least 3-4 inches of height for each dense subplot.
- Add extra width for long category labels.
- Add extra height for rotated x tick labels, legends, subtitles, or annotations.
- Use `dpi=300` for static report images.

Avoid shrinking text to fit too many panels. If the font must go below 8 pt for labels or ticks, split the figure.

## 4. Shared Axes and Scales

Use shared axes when panels are meant to be compared directly:

- Use shared y-axis for side-by-side bar charts, boxplots, and line charts comparing the same metric.
- Use shared x-axis for stacked time series or distribution panels with the same domain.
- Use the same bin edges for histograms that compare groups.
- Use the same color scale limits for heatmaps or density maps that compare magnitude.

Do not share axes when:

- Units differ.
- The ranges differ so much that one panel becomes unreadable.
- Independent scaling is explicitly needed to show within-panel shape.

If axes are not shared, make that clear in subtitles or axis labels.

## 5. Spacing and Alignment

Keep layout stable and readable:

- Use `constrained_layout=True` or `tight_layout()` for Matplotlib, then inspect output.
- Leave enough space for suptitle, subtitles, legends, colorbars, and rotated tick labels.
- Align y-axis labels across rows when possible.
- Align x-axis labels across columns when possible.
- Keep panel titles short and consistent.
- Use one shared x label or y label when all panels use the same variable.
- Remove duplicated axis labels inside grids when shared labels are clearer.
- Avoid text overlap between titles, tick labels, legends, annotations, and neighboring panels.

For long category labels:

- Prefer horizontal bar charts.
- Wrap or abbreviate labels only if meaning remains clear.
- Increase left margin instead of squeezing labels.
- Avoid 45-degree labels when horizontal labels would be clearer.

## 6. Titles, Subtitles, and Panel Labels

Use a hierarchy:

- Suptitle: main finding or shared question for the whole figure.
- Subtitle/caption: sample size, units, filters, weights, transformations, or date range.
- Panel title: the group, variable, or condition shown in that subplot.
- Panel labels `(A)`, `(B)`, `(C)` only when needed for academic reports or figure references.

Do not repeat the same long phrase in every panel title. Put shared context in the suptitle or caption.

## 7. Legends and Colorbars

Use one shared legend when all panels use the same encoding.

Rules:

- Place shared legends outside the grid when they would cover data.
- Use direct labels when there are only a few lines and labels fit.
- Keep legend order consistent with data order.
- Avoid one legend per subplot unless encodings differ.
- Use one shared colorbar for comparable heatmaps or maps.
- Use separate colorbars only when scales genuinely differ, and label them clearly.

## 8. Small Multiples and Facets

Small multiples work best when each panel repeats the same chart type and scale.

Rules:

- Sort facets by a meaningful value, natural order, or grouped category logic.
- Keep axes, bins, colors, and annotations consistent across facets.
- Show sample size in panel titles when group sizes differ.
- Limit facets to the number that remains readable in the output medium.
- For many categories, show top categories, paginate, or use an interactive dashboard.

## 9. Combined Charts

Use combined charts only when each component adds context.

Good combinations:

- Histogram + boxplot for distribution and outliers.
- Scatterplot + marginal histograms for relationship and distributions.
- Heatmap + top-pairs table for overview and exact values.
- Confusion matrix + classification report for prediction errors and metrics.

Rules:

- Make the main chart visually dominant.
- Keep secondary panels smaller and clearly related.
- Do not combine chart types that require unrelated scales or messages.
- Avoid dual y-axis unless explicitly justified and labeled.

## 10. Pre-export Checks

Before saving a multi-panel figure:

- Check that every panel is readable at final export size.
- Check that text does not overlap.
- Check that shared axes and color scales are intentional.
- Check that legends and colorbars do not cover data.
- Check that subplot order supports the comparison.
- Check that no empty panels remain.
- Check that the figure still works in grayscale if it will be printed.
