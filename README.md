# sales-profit-analysis
Sales & Profit Analysis (MySQL + Power BI)

End-to-end retail sales analysis using **MySQL** (data audit, cleaning, and KPI queries on 10,194 rows) and **Power BI** (interactive dashboard).

![Dashboard Preview](dashboard_preview.png)

## Key Numbers (2023–2026)
* **Revenue:** $2,326,153.86 | **Profit:** $292,273.46 | **Margin:** 12.56%
* **Orders:** 5,111 | **Avg Order Value:** $455.13

## Key Findings
* **Discounts over 40%** caused **-$100,029.73** in losses (-77.37% margin).
* **Furniture** made $754.4K in sales but only $19.7K in profit (2.61% margin).
* **Loss-making sub-categories:** Tables (-$17.8K), Bookcases (-$3.6K), and Supplies (-$1.2K).
* **Central region** averages a 24.1% discount and earns less profit ($39.9K) than South ($46.7K) despite higher sales.
* **Peak months:** Sep, Nov, and Dec. **Slowest:** Feb.

## Recommendations
1. Cap discounts at 20%–30% and review Central region pricing.
2. Reprice or scale back promotions on Tables, Bookcases, and Supplies.
3. Focus Q4 stock and marketing on high-margin Technology (especially Copiers) and Office Supplies.
4. Run targeted promos in February to smooth the seasonal dip.

## Repo Structure
* `sql/` — `01_audit.sql` (data checks) & `superstore_analysis.sql` (cleaning + queries)
* `data/` — Raw `.xls`, MySQL-ready CSV, and `superstore_clean.csv` (semicolon `;` delimited)
* `dashboard/` — `superstore_dashboard.pbix`
