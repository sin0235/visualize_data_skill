# Chart Selection Reference

Use this reference when deciding which chart to generate.

## 1. Principle

Choose charts by analytical question, variable type, number of variables, sample size, and audience.

A chart is good only if it makes an insight easier to see.

Prioritize visual encodings in this order:

1. Position on a common scale.
2. Length.
3. Angle.
4. Area.
5. Volume.
6. Color intensity.

Prefer dot plots, bar charts, boxplots, and scatterplots over pie charts, bubble charts, or 3D charts when they answer the same question. Human readers compare position and length more accurately than angle, area, or volume.

If numeric data is strongly skewed, highly concentrated, or spans several orders of magnitude, consider a log transform. Label transformed axes clearly, for example `log10(Starting_Salary)`, and explain the transformation in Vietnamese.

Scale rules:

- Fill the data region enough for the main structure to be visible; avoid large empty axis ranges that compress the data into a corner.
- Do not hide relevant outliers. If zooming or cropping is necessary, disclose it in the subtitle or caption and consider a companion full-range chart.
- For bar charts and proportion charts, start the value axis at zero so bar length remains proportional to value.
- For scatterplots, line charts, and distribution charts, zero is not mandatory when it would obscure the main pattern.
- For scatterplots, adjust aspect ratio when useful so the main trend is not artificially flattened or exaggerated. If the pattern is roughly linear, a slope visually near 45 degrees often makes deviations easier to see.

## 2. One Numeric Variable

Question: "Biến định lượng này phân bố như thế nào?"

Use:

- Histogram: first look at distribution shape, skewness, modes, gaps, and tails.
- Density curve / KDE: smooth distribution shape when sample size is large enough.
- Rug plot: show exact observations along one axis for small datasets.
- Boxplot: summarize median, quartiles, spread, and outliers.
- Violin plot: combine density shape with distribution summary.
- ECDF: compare cumulative distribution without binning bias.
- Q-Q plot: compare one distribution with a theoretical distribution, often normality.

Rules:

- Use histogram first for a single numeric feature.
- Add boxplot when outliers or spread matter.
- Use rug plot only when the number of points is small enough to remain readable.
- Avoid KDE for tiny samples because smoothing can imply nonexistent structure.
- Try multiple bin widths for histograms when the distribution shape is important. Too-wide bins hide structure; too-narrow bins add noise.
- Use violin plot when density shape matters and the audience can interpret it.
- Use Q-Q plot for distribution diagnostics, not for general audiences unless explained.
- Use log scale only when skew is strong or values span several orders of magnitude.
- For very small samples, show raw observations with rug, strip, or dot plots instead of smoothed density or boxplot summaries.

## 3. One Categorical Variable

Question: "Nhóm nào nhiều/ít và tỷ lệ giữa các nhóm ra sao?"

Use:

- Bar chart: compare count, frequency, or percentage by category.
- Horizontal bar chart: use for many categories or long labels.
- Dot plot: compare ordered categories with less visual clutter than bars.
- Line plot: compare counts or rates only when categories have a meaningful order.
- Pareto chart: show concentration and cumulative contribution.
- Pie chart: show rough percentage split only for 2-3 categories.

Rules:

- Sort bars or dots by value unless natural order matters.
- Preserve natural order for ordinal categories.
- For nominal categories, avoid alphabetical sorting unless names themselves are the analytical target; sort by count, percentage, median, or another relevant statistic.
- Use percentages when comparing datasets or groups with different sizes.
- Prefer bar chart or dot plot over pie chart for most comparisons.
- Avoid pie chart for more than 3 categories; never use it for many slices.
- Group rare categories visually as `Other` only if needed and explain the grouping.
- Remember that bar width does not encode data in a bar chart.
- Do not use line plots for unordered nominal categories because the connecting line can imply a nonexistent sequence.

## 4. Two Numeric Variables

Question: "Hai biến định lượng có liên hệ thế nào?"

Use:

- Scatterplot: core chart for linear, nonlinear, clustered, or outlier patterns.
- Scatterplot + regression line: show trend when a trend estimate is meaningful.
- Scatterplot + smooth curve: show nonlinear trend when the smoothing method is appropriate and clearly described.
- Hexbin: reduce overplotting by grouping dense point clouds into hexagons.
- 2D KDE / density contour: show high-density regions when many points overlap.
- Correlation heatmap: summarize pairwise association among many numeric variables.
- Q-Q plot: compare quantiles of two numeric distributions directly.
- Pairplot: quick scan, not final report unless readable.

Rules:

- Use alpha transparency when points overlap.
- Add trendline only when it helps interpretation.
- Use hexbin or 2D KDE when overplotting hides density.
- For large datasets, prefer aggregation, hexbin, 2D KDE, or sampling over opaque scatterplot clouds.
- Tune smoothing or aggregation parameters. Too much smoothing hides substructure; too little smoothing shows noise.
- Check outliers because they can distort correlation.
- Mention that correlation is not causation.
- For correlation heatmaps, name the metric when known: Pearson, Spearman, cosine similarity, covariance, or another relevant measure.
- If using log axes, explain whether one axis or both axes were transformed.

## 5. Two Categorical Variables

Question: "Hai biến định tính có liên hệ hoặc khác biệt tỷ lệ không?"

Use:

- Side-by-side bar plots: compare counts or percentages across category combinations.
- Grouped bar chart: compare categories within groups.
- 100% stacked bar chart: compare proportional structure.
- Overlaid lines / point-line plot: compare category profiles with less ink than bars when category order is meaningful.
- Contingency heatmap: show many category combinations.
- Mosaic plot: show cross-tabulated frequency through rectangle area.

Rules:

- Use counts when absolute volume matters.
- Use percentages when comparing structures between groups.
- Prefer side-by-side bars for simple two-variable categorical comparisons.
- Use 100% stacked bars only when the main question is composition.
- Avoid stacked bars and stacked lines when the comparison requires reading middle segments from a shifting baseline. Use side-by-side bars, separate lines, small multiples, or a heatmap instead.
- Use mosaic plots only for advanced categorical association and explain the area encoding.
- Avoid stacked bars with too many segments.

## 6. One Numeric and One Categorical Variable

Question: "Giá trị định lượng khác nhau thế nào giữa các nhóm?"

Use:

- Side-by-side box plots: compare median, spread, and outliers across groups.
- Violin plots by category: compare distribution shape across groups.
- Strip/swarm overlay: show raw observations when sample size allows.
- Overlaid density curves: compare distribution overlap, modes, and spread across groups.
- Bar chart with confidence interval: compare summary statistics, usually mean.
- Point plot: compare ordered categories or estimated summaries.

Rules:

- Prefer boxplot or violin plot when distribution matters.
- Use bar chart only when comparing summary statistics, not full distributions.
- Show sample size per group when possible.
- If group sizes are unequal, mention it.
- Avoid overlaid density curves when there are too many categories or heavy overlap.
- Do not use KDE, violin plots, or boxplot summaries for groups with very few observations unless raw points are also shown.

## 7. Time Series

Question: "Giá trị thay đổi theo thời gian thế nào?"

Use:

- Line chart: show trend over ordered time.
- Rolling average line: smooth noisy trend with a clearly labeled window.
- Area chart: show cumulative or volume trend.
- Seasonal plot: compare monthly, quarterly, or cyclical patterns.
- Calendar heatmap: show daily activity or intensity.
- Candlestick chart: show open, high, low, and close values, usually financial data.

Rules:

- Use line chart for ordered continuous time.
- Do not use bar chart for long continuous time unless discrete period totals matter.
- Label rolling average windows clearly.
- Mark major events if relevant and known.
- For financial values across years, adjust for inflation or clearly state that values are nominal.
- For cohort patterns across years, use separate lines, facets, or explicit cohort labels.
- Use candlestick charts only when the data has `Open`, `High`, `Low`, and `Close` values or equivalent fields.

## 8. Multiple Variables

Use:

- Facet grid: same chart split by category.
- Bubble plot: encode x, y, size, and color; use carefully.
- Pairplot: scan numeric relationships.
- Heatmap: compare matrix-like values.
- Parallel coordinates: compare profiles across multiple variables.
- Network diagram: show nodes and edges, such as people, countries, entities, dependencies, interactions, or relationships.
- Map: show spatial distribution when the dataset contains geographic fields such as latitude/longitude, region, province, country, or geometry.

Rules:

- Prefer faceting over overloaded legends.
- Do not encode too many variables in one chart.
- Watch for the curse of dimensionality: every added grouping variable can make each subgroup too small to compare honestly.
- Before adding color, marker shape, size, or facets, check whether each resulting group still has enough observations.
- Avoid bubble charts if area perception may mislead.
- Avoid radar charts for rigorous analysis unless explicitly requested.
- Use network diagrams only when the dataset has explicit node-edge structure.
- For network diagrams, state what nodes and edges represent, and use a layout appropriate to the graph, such as force-directed, Fruchterman-Reingold, Kamada-Kawai, circular, or hierarchical.
- Use maps when location is central to the question; do not reduce spatial data to only histograms if geographic distribution matters.
- If survey weights are present, use them for histograms, bar charts, rates, and summaries intended to represent the population.

## 9. Basic vs Advanced Charts

### Basic Charts

Use for first report version, presentation slides, and non-technical audiences:

- Bar chart
- Dot plot
- Line chart
- Histogram
- Boxplot
- Scatterplot
- Heatmap
- Map

### Advanced Charts

Use only when they answer the question better:

- KDE / density curve
- Rug plot
- Violin plot
- ECDF
- Q-Q plot
- Hexbin
- 2D KDE / density contour
- Mosaic plot
- Facet grid
- Candlestick chart
- Network diagram
- Choropleth or point map
- SHAP summary plot
- Partial dependence plot
- Calibration curve
- Residual diagnostic plot
- Interactive dashboard

Avoid advanced charts when they are decorative, too dense, or hard to explain.

## 10. Single vs Combined Charts

Use one chart if one question has one main message.

Use combined charts when context matters:

- Histogram + boxplot: distribution + outliers.
- Histogram + rug plot: distribution + exact observations for small samples.
- Density curve + rug plot: smooth shape + exact observations for small samples.
- Scatterplot + regression line: relationship + trend.
- Scatterplot + smooth curve: relationship + nonlinear trend.
- Boxplot + strip plot: group distribution + raw points.
- Violin plot + boxplot: distribution shape + summary statistics.
- Heatmap + top correlation table: overview + exact values.
- Confusion matrix + classification report: errors + metrics.

Avoid combined charts when there are too many legends, encodings, or annotations.

## 11. Chart Anti-Patterns

Avoid:

- Pie charts with more than 3 slices.
- 3D charts for normal EDA.
- Dual y-axis unless absolutely necessary.
- Rainbow heatmaps.
- Bars for numeric distributions.
- Overplotting without alpha, hexbin, 2D KDE, or sampling.
- Adding too many grouping dimensions through facets, colors, shapes, or sizes until subgroup sample sizes become too small.
- Leaving huge empty axis regions that compress the useful data pattern.
- Truncating bar-chart or proportion-chart axes away from zero.
- Sorting nominal categories alphabetically when value-based ordering would clarify comparison.
- Stacked bars or stacked lines for comparisons that need a stable baseline.
- Smoothing tiny samples or using histogram bins/KDE bandwidths without checking sensitivity.
- Ignoring survey weights when visualizing population estimates.
- Showing nominal financial values across years without inflation adjustment or disclosure.
- Ignoring geographic context when spatial fields are central.
- Tiny unreadable facet grids.
- Bubble charts where area comparisons are the main message.
- Network diagrams when there is no real node-edge relationship.
- Candlestick charts when OHLC-style fields are absent.
- Charts without title, unit, or insight.
