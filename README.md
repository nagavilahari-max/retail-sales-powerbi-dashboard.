# Retail Sales Data Validation & Power BI Dashboard

End-to-end retail sales analysis and data validation project covering 52,000+ transactions across five regions. The workflow focuses on identifying inconsistent records, standardizing transactional data, and presenting clear KPIs for business review.

## Objectives
- Validate raw retail sales data for nulls, duplicate order IDs, invalid dates, and negative quantities or prices.
- Standardize regional names, product categories, and currency formatting using Power Query.
- Build an interactive Power BI dashboard tracking revenue, profit, order volume, and regional performance.

## Tools Used
- Power BI (Power Query, DAX, Data Modeling)
- SQL (Data Validation Checks)
- Microsoft Excel

## Key KPIs Tracked
- Total Revenue
- Total Profit & Profit Margin (%)
- Total Orders & Units Sold
- Average Order Value (AOV)
- Revenue by Region & Category
- Month-over-Month Sales Trend

## Files Included
- `README.md` — Project overview, validation workflow, and KPI summary
- `dax_measures.dax` — Core DAX formulas used in the dashboard
- `validation_checks.sql` — SQL scripts for pre-import data quality checks
- `screenshots/` — Visual previews of the dashboard pages

## Key Takeaways
- Separating data validation checks in SQL before loading into Power BI prevents silent KPI distortion.
- Explicit DAX measures ensure consistent filtering across regional and category slicers.
