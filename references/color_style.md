# Color and Style Reference

## 1. Principle

Color should encode meaning, not decoration.

Priorities:

1. Clarity
2. Consistency
3. Accessibility
4. Scientific neutrality
5. Aesthetics

Avoid:

- Rainbow palettes
- Overly saturated colors
- Colors that are so dark they hide differences or so bright they cause eye fatigue
- Too many colors in one chart
- Red/green-only comparisons
- Decorative gradients that do not encode data
- Using color when position/length already communicates the message
- Using color as the only channel for important information
- Decorative 3D effects, heavy shadows, textures, or clip-art that do not encode information

## 2. Palette by data type

### Qualitative palette

Use for nominal categories with no natural order.

Examples:

- `Field_of_Study`
- `Gender`
- `Institution_Type`
- `Employment_Status`

Rules:

- Use a qualitative palette for categorical data.
- Use a maximum of 7 distinct colors in one chart.
- If more categories exist, show top categories and visually group the rest as `Other`.
- For more than 7 important categories, use faceting, grouping, direct labels, filtering, or a table instead of adding more colors.
- Keep category-color mapping consistent across charts.

Recommended palettes:

- Seaborn/Matplotlib: `colorblind`, `tab10`, `Set2`, `Dark2`
- Plotly: `Plotly`, `Safe`, `Set2`

### Sequential palette

Use for ordered low-to-high values.

Examples:

- Missing value percentage
- Frequency counts
- Salary levels
- Model score intensity

Rules:

- Use a sequential palette for numeric values that move from low to high.
- Light color = lower value.
- Dark color = higher value.
- Use for heatmaps and intensity charts.
- Do not use unrelated categorical hues for ordered numeric magnitude.

Recommended palettes:

- Seaborn/Matplotlib: `viridis`, `mako`, `crest`, `Blues`, `Cividis`
- Plotly: `Viridis`, `Blues`, `Cividis`

Prefer perceptually uniform palettes such as `viridis` or `Cividis` for ordered magnitude.

### Diverging palette

Use when values diverge around a meaningful center.

Examples:

- Correlation from -1 to +1
- Residuals around 0
- Difference from average
- Change compared with baseline

Rules:

- Use a diverging palette when values have a meaningful center and both extremes matter.
- Neutral color around center.
- One side for negative values.
- One side for positive values.
- Set center explicitly when possible.

Recommended palettes:

- Seaborn/Matplotlib: `vlag`, `coolwarm`, `RdBu_r`
- Plotly: `RdBu`, `BrBG`

Use diverging palettes for examples such as residuals around 0, change versus baseline, correlations from -1 to +1, or two-sided political/election comparisons.

## 3. Highlighting

If one category/value is important:

- Use neutral gray for context.
- Use one accent color for the key category.
- Add annotation instead of using many bright colors.

Example:

- Highlight `Field_of_Study = Computer Science`.
- Keep other `Field_of_Study` categories neutral.

## 4. Background and grid

For academic reports:

- Use white or very light background.
- Use subtle gridlines.
- Remove unnecessary borders.
- Avoid dark background unless requested.

For dashboards:

- Use light theme by default.
- Use dark theme only if requested.
- Ensure text contrast is readable.

## 5. Accessibility and Display Context

Design charts for readers with color-vision deficiencies and for the output medium.

Rules:

- Avoid red/green-only encodings because red-green color blindness is common.
- Use high contrast between foreground text, marks, and background.
- Do not rely only on color to encode important groups or states; combine color with direct labels, marker shape, line style, annotation, or faceting when possible.
- Check that the chart remains understandable in grayscale when it may be printed or exported to a report.
- Avoid very saturated adjacent colors that can create afterimage or visual vibration.
- Avoid dark palettes for long-form analytical reading unless the user requests a dark dashboard.
- Use colorblind-safe and perceptually uniform palettes from established tools when possible, such as ColorBrewer, Adobe Color, Pantone Connect, or accessibility checkers like wearecolorblind.com.

## 6. Typography and spacing

Use readable defaults:

- Title: state the main finding, not just the chart type or variable names.
- Subtitle: context, sample size, unit.
- Axis labels: original variable name + Vietnamese explanation if useful.
- Tick labels: not crowded.
- Legend: only when necessary.
- Annotation: point directly to important outliers, events, or thresholds.

Every standalone chart should include enough context for a reader to understand it without reading the full report:

- Main finding in the title.
- Axis labels with units where applicable.
- Sample size, filters, weighting, time period, or transformation in subtitle/caption when relevant.
- Clear legend when color, line type, marker shape, or facets encode groups.
- Reference lines when they clarify interpretation, such as `y = x`, target thresholds, policy cutoffs, or historical events.

## 7. Number formatting

Use:

- Thousands separator for large numbers.
- Percentage format for proportions.
- 1–2 decimals for most statistics.
- Avoid excessive decimals.

Examples:

- `45,000`
- `12.5%`
- `0.83`

## 8. Consistency

Once a category has a color, keep it consistent.

Example:

- If `Computer Science` is blue in one chart, keep it blue in other charts.
- If `Business` is orange, keep it orange.

Do not let each chart randomly reassign colors.

## 9. Context and Chartjunk

Remove chartjunk:

- 3D effects for non-3D data.
- Decorative gradients, heavy shadows, textures, and unnecessary borders.
- Redundant legends, repeated labels, and ornamental icons.
- Gridlines that dominate the data.
- Text that does not support interpretation.

Keep useful context:

- Use subtle reference lines for baselines, targets, equality lines, or important events.
- Add annotations for important outliers, inflection points, or group differences.
- Keep annotations sparse; too many annotations become clutter.
- Show units, time period, filters, and data source when they affect interpretation.

## 10. Data Design Context

Reflect data collection design in the visual:

- If survey weights exist, use weighted counts, percentages, histograms, and summaries for population-level claims.
- If sampling is uneven, state it and avoid treating sample proportions as population proportions without weights.
- If comparing financial values over time, adjust for inflation when possible or state that values are nominal.
- If cohorts matter, separate cohorts with lines, facets, or clear labels.
- If geography matters, use maps or spatial grouping instead of only non-spatial summaries.
