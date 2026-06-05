# EDA Templates

## 1. Minimal EDA set

Use when time is limited:

1. Dataset overview table
2. Missing values bar chart
3. Target distribution
4. Top categorical distributions
5. Correlation heatmap
6. 3–5 feature-vs-target charts
7. Short Vietnamese insight summary

## 2. Full EDA set

Use for academic reports:

1. Data overview
2. Missing values chart
3. Duplicate and unique value summary
4. Numeric distributions
5. Categorical distributions
6. Target variable distribution
7. Outlier diagnostics
8. Correlation heatmap
9. Top correlation pairs
10. Numeric feature vs target charts
11. Categorical feature vs target charts
12. Group comparison by important categories
13. Multivariate/facet analysis
14. Optional model-based feature importance
15. Summary of insights and limitations

## 3. Employment-after-graduation template

For student outcome datasets, prioritize:

### Outcomes

- `Job_Offers`
- `Starting_Salary`
- `Career_Satisfaction`
- `Employment_Status`

### Academic profile

- `High_School_GPA`
- `SAT_Score`
- `University_GPA`

### Experience and employability

- `Internships_Completed`
- `Projects_Completed`
- `Certifications`
- `Soft_Skills_Score`
- `Networking_Score`

### Group variables

- `Field_of_Study`
- `Gender`
- `Institution_Type`
- `Region`

### Suggested charts

1. Missing value percentage by column.
2. Distribution of `Starting_Salary`.
3. Distribution of `Job_Offers`.
4. Boxplot of `Starting_Salary` by `Field_of_Study`.
5. Boxplot of `Job_Offers` by `Field_of_Study`.
6. Scatterplot: `University_GPA` vs `Starting_Salary`.
7. Scatterplot: `Soft_Skills_Score` vs `Job_Offers`.
8. Bar chart: average/median `Starting_Salary` by `Certifications`.
9. Correlation heatmap for numeric variables.
10. Feature importance if a predictive model is created.

### Scientific cautions

Always mention:

- Observational data cannot prove causality.
- There may be selection bias.
- Outcomes may depend on omitted variables such as university ranking, family background, region, industry, macro labor market, and prior experience.
- Group comparisons should consider sample size imbalance.

## 4. Insight report sections

Write `outputs/reports/visualization_insights.md` with:

1. Tổng quan dữ liệu
2. Chất lượng dữ liệu
3. Phân phối biến mục tiêu
4. Các biến liên quan mạnh nhất
5. Khác biệt giữa các nhóm
6. Kết quả mô hình nếu có
7. Hạn chế và lưu ý khoa học
8. Đề xuất bước tiếp theo
