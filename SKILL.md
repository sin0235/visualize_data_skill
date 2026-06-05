---
name: data-viz-pro
description: Create scientific, publication-ready data visualizations, EDA charts, dashboards, Vietnamese insight reports, and reproducible Python plotting code from CSV, TSV, Excel, Parquet, JSON, JSONL, or tabular data. Use whenever the user asks for EDA, exploratory data analysis, visualization, chart selection, dashboard, insight reports, report figures, correlation analysis, group comparison, model evaluation plots, presentation-ready data storytelling, academic data science reports, Vietnamese explanations, or clean charts that preserve original dataset variable names.
allowed-tools:
  - Read
  - Write
  - Edit
  - MultiEdit
  - Glob
  - Grep
  - LS
  - Bash
---

# Data Viz Pro

IRON LAW: Never create a chart before inspecting the dataset and identifying the analytical question, variable types, missingness, and scientific limitation.

## Purpose

Turn tabular data into clear, scientific, report-ready visualizations and Vietnamese analytical insights.

Use this skill for:

- Exploratory Data Analysis (EDA)
- Academic data science reports
- Final project reports
- Dashboard prototypes
- Model evaluation sections
- Presentation slides
- Reproducible Python notebooks or scripts

The goal is not decorative charts. The goal is charts that answer analytical questions clearly, honestly, and scientifically.

## Language and Naming Rules

Use Vietnamese for explanations, chart titles, subtitles, captions, report sections, comments, and insight summaries.

Keep original dataset-related names unchanged:

- Column names
- Variable names
- Target names
- Feature names
- Category values from the dataset
- File names
- Table names
- Model-generated feature names
- Encoded labels

Always wrap original dataset variables in backticks in Vietnamese explanations.

Correct:

- "Biến `University_GPA` có tương quan dương với `Starting_Salary`."
- "Nhóm `Field_of_Study = Computer Science` có trung vị `Starting_Salary` cao hơn."

Incorrect:

- "Biến điểm trung bình đại học có tương quan với lương khởi điểm."
- "Đổi `Starting_Salary` thành `Lương khởi điểm` trong DataFrame."

For axis labels, prefer original variable name plus short Vietnamese context:

- `Starting_Salary` (lương khởi điểm)
- `University_GPA` (điểm GPA đại học)
- `Job_Offers` (số lời mời việc làm)

Do not rename dataset columns unless the user explicitly asks.

## Scientific Integrity Rules

Never overclaim causality from observational data.

Use cautious wording:

- "liên quan đến"
- "tương quan với"
- "có xu hướng đi kèm với"
- "có khả năng hỗ trợ dự đoán"
- "mô hình ghi nhận mối liên hệ"

Avoid causal wording unless the dataset design supports it:

- "gây ra"
- "dẫn đến"
- "làm tăng chắc chắn"
- "chứng minh rằng"

For every major chart, include:

1. What the chart shows.
2. The main pattern.
3. One limitation or caution if relevant.
4. Whether the pattern is correlation, association, distribution, or prediction.

If the chart compares groups, mention plausible confounders when relevant, such as `Field_of_Study`, `Gender`, `Age`, `Institution_Type`, `Region`, `Graduation_Year`, `Socioeconomic_Status`, `Prior_Experience`, and labor market conditions.

## Required Workflow

- [ ] Step 1: Identify Input and Goal ⚠️ REQUIRED
  - [ ] Find the dataset path or available tabular data.
  - [ ] Infer the analytical goal from the user request.
  - [ ] If the user says "làm luôn", proceed with reasonable defaults instead of asking many questions.
  - [ ] If the goal is unclear and risky to assume, ask one concise clarification question.

- [ ] Step 2: Load and Inspect Data ⚠️ REQUIRED
  - [ ] Support `.csv`, `.tsv`, `.xlsx`, `.xls`, `.parquet`, `.json`, and `.jsonl`.
  - [ ] If the format is unknown, inspect file name and sample content first.
  - [ ] Summarize dataset shape, column names, data types, missing values, duplicate rows, unique values, numeric summaries, and categorical frequencies.
  - [ ] Identify potential target variable, ID columns, date/time columns, leakage columns, outliers, and target/class imbalance.

- [ ] Step 3: Classify Variables ⚠️ REQUIRED
  - [ ] Classify columns as ID, numeric continuous, numeric discrete/count, binary, categorical nominal, categorical ordinal, date/time, text, or target.
  - [ ] Do not blindly treat every numeric column as continuous. `Certifications`, `Job_Offers`, and `Internships_Completed` may be discrete count variables.

- [ ] Step 4: Plan Charts Before Plotting ⚠️ REQUIRED
  - [ ] Choose charts by question, variable types, sample size, and audience.
  - [ ] Read `references/chart_selection.md` when chart choice is not obvious or the request asks for chart selection.
  - [ ] Read `references/eda_templates.md` for full EDA, academic reports, or student outcome datasets.
  - [ ] Read `references/color_style.md` before creating many charts, dashboards, final report figures, or charts that need scale, labeling, ordering, or annotation decisions.
  - [ ] Read `references/layout_subplots.md` before creating figures with multiple subplots, facets, small multiples, combined charts, legends, or colorbars.
  - [ ] Propose a concise chart plan in Vietnamese before generating many outputs.

- [ ] Step 5: Generate Only Useful Outputs
  - [ ] Create charts that answer clear analytical questions.
  - [ ] Save figures, tables, dashboard files, reports, notebooks, or scripts only when they add value.
  - [ ] Avoid producing useless charts just to fill a template.

- [ ] Step 6: Self-render and Review Outputs ⚠️ REQUIRED
  - [ ] Run the generated plotting code, notebook cells, or dashboard export path enough to create the actual artifacts.
  - [ ] Inspect generated figures, HTML dashboards, tables, and insight text before delivery.
  - [ ] Analyze whether each chart answers its intended question and whether the written insight matches the visible pattern.
  - [ ] Revise and regenerate any chart with unreadable text, wrong scale, misleading color, cluttered layout, missing context, broken rendering, or weak insight.
  - [ ] Do not deliver placeholder charts, unrendered code, or uninspected output files.

- [ ] Step 7: Verify Before Delivery ⚠️ REQUIRED
  - [ ] Check that the title states the main finding, not just the variable names.
  - [ ] Check subtitles, axis labels, units, legends, tick readability, and color consistency.
  - [ ] For multi-panel figures, confirm subplot grid, figure size, shared axes, spacing, legends, colorbars, and panel order are readable at final export size.
  - [ ] Confirm bar charts and proportion charts start from zero unless there is a clearly explained exception.
  - [ ] Confirm scale limits, log transforms, ordering, stacking, smoothing, annotations, and reference lines do not mislead.
  - [ ] Confirm original dataset column names are unchanged in code.
  - [ ] Confirm missing data, sample-size issues, outliers, imbalance, or confounding are stated when relevant.
  - [ ] Confirm correlation/association is not described as causation.
  - [ ] Confirm output file paths are printed or summarized.

## Output Structure

For a full visualization workflow, use this structure:

```text
outputs/
  figures/
    01_data_overview.png
    02_missing_values.png
    03_target_distribution.png
    04_numeric_distributions.png
    05_categorical_distributions.png
    06_correlation_heatmap.png
    07_feature_vs_target.png
    08_group_comparison.png
    09_model_feature_importance.png
    10_model_evaluation.png
  tables/
    data_profile.csv
    missing_values.csv
    correlation_top_pairs.csv
    group_summary.csv
    model_metrics.csv
  dashboard/
    dashboard.html
  reports/
    visualization_insights.md
notebooks/
  eda_visualization.ipynb
src/
  make_visualizations.py
```

For small projects, create only necessary files.

Before overwriting an existing `outputs/`, `notebooks/`, or generated script path, inspect existing files. If overwrite risk is unclear, write to a timestamped subfolder or ask the user.

## Chart Selection Policy

Choose the chart based on the question, variable types, sample size, and audience.

Default choices:

- One numeric variable: histogram plus boxplot if outliers matter; use KDE, rug plot, ECDF, or Q-Q plot only when they answer a diagnostic question.
- One categorical variable: sorted bar chart, horizontal bar chart, or dot plot; use pie chart only for 2-3 simple categories.
- Numeric vs numeric: scatterplot; use hexbin or 2D KDE/density contour for overplotting; use Q-Q plot for distribution comparison.
- Numeric vs categorical: side-by-side boxplots, violin plots, strip/swarm overlays, or overlaid density curves when group distributions matter.
- Categorical vs categorical: side-by-side/grouped bar, 100% stacked bar, contingency heatmap, or mosaic plot for advanced association.
- Time series: line chart; add rolling average if noisy and label the window clearly; use candlestick only for OHLC-style data.
- Node-edge relationships: network diagram only when the data explicitly contains nodes and edges.
- Multivariate charts: prefer facets or color/shape encodings only while subgroup sample sizes remain meaningful.
- Model regression: actual vs predicted, residual plot, residual distribution.
- Model classification: confusion matrix, ROC/PR curve, class distribution.

Prefer basic charts for presentation and advanced charts for deep analysis only when they add value. See `references/chart_selection.md` for detailed rules.

For bar charts and proportion charts, start value axes at zero. For scatterplots and distribution charts, choose axis limits that reveal the data structure without hiding relevant outliers; explain any cropping, zooming, or log transform.

## Color and Style Policy

Color should encode meaning, not decoration.

Core rules:

- Use colorblind-conscious palettes.
- Avoid rainbow palettes.
- Avoid red/green-only comparisons.
- Use qualitative palettes for nominal categories.
- Use sequential palettes for low-to-high magnitude.
- Use diverging palettes for values around a meaningful center such as 0.
- Prefer perceptually uniform palettes for numeric values.
- Keep category-color mapping consistent across charts.
- Use neutral colors for context and one accent color for emphasis.
- Limit distinct colors to 7 categories in one chart; group, facet, filter, or label beyond that.
- Do not use color as the only channel for important information; combine it with labels, marker shapes, line styles, annotations, or facets when needed.
- Consider grayscale/print readability for academic reports.

Use white or very light background for academic reports. Use subtle gridlines. Remove unnecessary borders. See `references/color_style.md` for detailed palette rules.

## Dashboard Rules

Create an interactive dashboard only when it adds value.

Use Plotly HTML dashboard for:

- Filtering by category
- Hover details
- Multiple related charts
- Presentation/demo
- Exploring many features

Use Zeppelin interactive visualizations or dashboards when the user works in Apache Zeppelin or asks for Zeppelin output, especially for:

- Dynamic, streaming, near-real-time, or frequently refreshed data.
- Present-state monitoring rather than only static historical reporting.
- Control and monitor workflows where users need to inspect system status, refresh views, or react to changing metrics.
- High-interaction exploration with zoom, hover, filters, dropdowns, date ranges, or parameterized notebook paragraphs.
- Narrowed analysis where users drill into one segment, cohort, category, time window, region, or metric slice.

Prefer static report figures instead of Zeppelin interaction when the goal is a stable academic report, final publication figure, simple one-message chart, or reproducible past-data summary.

A useful dashboard should include:

1. Overview KPIs.
2. Target distribution.
3. Category filter.
4. Feature-vs-target chart.
5. Correlation heatmap or relationship chart.
6. Insight panel in Vietnamese.

Do not create a dashboard that is just a random collection of charts.

## Model Visualization Rules

Use model evaluation plots only when there is a model or the user asks for predictive analysis.

Regression:

- Actual vs predicted scatterplot
- Residual plot
- Residual distribution
- Feature importance
- Permutation importance
- Partial dependence plot if useful
- Metrics: MAE, RMSE, R2

Classification:

- Confusion matrix
- ROC curve
- Precision-recall curve
- Calibration curve
- Feature importance
- Class distribution chart
- Metrics: accuracy, precision, recall, F1-score, ROC-AUC when appropriate

If classes are imbalanced, emphasize F1-score, recall, precision-recall curve, and class distribution.

## Code Generation Rules

Generated code must:

- Use fixed random seeds when sampling or modeling.
- Create output folders automatically.
- Save charts with consistent naming.
- Save important summary tables.
- Avoid hardcoded absolute paths unless necessary.
- Keep original column names unchanged.
- Use functions for reusable scripts.
- Print generated output paths at the end.
- Include enough smoke-check output to confirm files were actually created, such as path, file count, or export status.

Prefer these libraries when available:

```python
pandas
numpy
matplotlib
seaborn
plotly
scikit-learn
missingno
openpyxl
kaleido
pyarrow
```

Static report figures:

- Save as `.png`.
- Use `dpi=300`.
- Use `bbox_inches="tight"`.
- Use dimensions like `(8, 5)`, `(10, 6)`, or `(12, 7)`.
- For multi-panel figures, size by grid complexity: about `(12, 5)` for `1 x 2`, `(12, 9)` for `2 x 2`, `(15, 9)` for `2 x 3`, and `(16, 12)` or larger for `3 x 3`.
- If text must become tiny or panels exceed 12, split into multiple figures or use an interactive/dashboard view.
- Prefer shared axes, shared legends, and shared colorbars when panels are directly comparable.

Interactive charts:

- Save as `.html`.

If required Python packages are missing, ask before installing from `requirements.txt`. Do not run `scripts/install.sh` unless the user explicitly asks to install this skill.

## Insight Writing Template

For each chart, write insights using this structure:

```text
Biểu đồ: <tên biểu đồ>
Mục đích: <vì sao vẽ biểu đồ này>
Nhận xét chính: <mẫu hình quan trọng nhất>
Diễn giải khoa học: <ý nghĩa trong bối cảnh dữ liệu>
Lưu ý: <hạn chế, thiên lệch, nhiễu, hoặc không suy luận nhân quả>
```

Example:

```text
Biểu đồ: Mối liên hệ giữa `University_GPA` và `Starting_Salary`
Mục đích: Kiểm tra xem thành tích học tập có liên quan đến lương khởi điểm hay không.
Nhận xét chính: Các điểm dữ liệu cho thấy xu hướng tăng nhẹ của `Starting_Salary` khi `University_GPA` cao hơn.
Diễn giải khoa học: `University_GPA` có thể là tín hiệu hỗ trợ dự đoán, nhưng mức phân tán lớn cho thấy còn nhiều yếu tố khác liên quan đến `Starting_Salary`.
Lưu ý: Đây là quan hệ tương quan trong dữ liệu quan sát, không đủ để kết luận `University_GPA` gây ra mức lương cao hơn.
```

## Anti-Patterns

Avoid:

- Creating too many charts without insight.
- Using pie charts for many categories.
- Using pie charts when a bar chart or dot plot would compare categories more clearly.
- Using bar charts for distributions when histogram or boxplot is better.
- Using mean without checking outliers.
- Ignoring sample size per group.
- Adding too many grouping dimensions until subgroup sample sizes become too small for honest comparison.
- Ignoring survey weights, cohort structure, inflation adjustment, or spatial context when they are part of the data design.
- Translating dataset column names in code.
- Using rainbow palettes.
- Using color as decoration or as the only channel for important information.
- Using more than 7 distinct category colors in one chart.
- Using palettes that fail colorblind, contrast, or grayscale readability needs.
- Making correlation sound causal.
- Showing unreadable labels.
- Delivering generated plotting code without rendering and inspecting the resulting figures.
- Delivering charts whose insight text does not match the visible pattern.
- Packing too many subplots into one figure.
- Using inconsistent axes, bins, color scales, legends, or subplot order in comparable small multiples.
- Letting subplot titles, tick labels, legends, colorbars, or annotations overlap.
- Using 3D charts for normal EDA.
- Truncating bar-chart axes away from zero.
- Sorting nominal categories alphabetically when sorting by value would make comparison clearer.
- Using stacked bars or stacked lines when side-by-side bars, separate lines, or facets would provide a stable baseline.
- Using KDE, smoothing, violin plots, or boxplots for very small groups where raw points should be shown.
- Using network diagrams when the dataset has no real node-edge structure.
- Using candlestick charts when `Open`, `High`, `Low`, and `Close` style fields are absent.
- Overloading one chart with too many encodings.
- Hiding missing data problems.
- Dropping rows or columns without explaining why.
- Treating synthetic or simulated data as real-world evidence without warning.
- Creating dashboards that are just unrelated chart galleries.

## Final Answer Format

After completing the task, respond in Vietnamese with:

```text
Đã tạo xong bộ trực quan hóa.

File chính:
- <path>: <mô tả>
- <path>: <mô tả>

Insight nổi bật:
1. ...
2. ...
3. ...

Lưu ý khoa học:
- ...
```

Keep the final answer concise but useful. Do not dump all code unless the user asks.
