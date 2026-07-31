-- ============================================================
-- Sales Performance Dashboard — SQL Queries
-- Schema: sales_data(Date, Region, Category, Product, Units, Revenue, Cost, Profit)
-- ============================================================

-- 1. Monthly revenue & profit trend (feeds the trend line chart)
SELECT
    DATE_FORMAT(sale_date, '%Y-%m')      AS month,
    SUM(revenue)                         AS total_revenue,
    SUM(profit)                          AS total_profit,
    SUM(units)                           AS total_units,
    ROUND(SUM(profit) / SUM(revenue) * 100, 2) AS profit_margin_pct
FROM sales_data
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY month;

-- 2. Revenue, profit and margin by region (feeds the region bar chart / slicer)
SELECT
    region,
    SUM(revenue)                         AS total_revenue,
    SUM(profit)                          AS total_profit,
    SUM(units)                           AS total_units,
    ROUND(SUM(profit) / SUM(revenue) * 100, 2) AS profit_margin_pct
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;

-- 3. Revenue by category (feeds the category donut chart)
SELECT
    category,
    SUM(revenue) AS total_revenue,
    SUM(profit)  AS total_profit,
    SUM(units)   AS total_units
FROM sales_data
GROUP BY category
ORDER BY total_revenue DESC;

-- 4. Top products by revenue (feeds the top products panel)
SELECT
    product,
    category,
    SUM(revenue) AS total_revenue,
    SUM(units)   AS total_units
FROM sales_data
GROUP BY product, category
ORDER BY total_revenue DESC
LIMIT 10;

-- 5. Year-over-year growth (used for the YoY KPI card)
SELECT
    YEAR(sale_date) AS sale_year,
    SUM(revenue)     AS total_revenue
FROM sales_data
GROUP BY YEAR(sale_date);

-- YoY growth %, computed from the two yearly totals above:
-- ((revenue_2024 - revenue_2023) / revenue_2023) * 100

-- 6. Region x month cross-filter table (powers the region drill-through)
SELECT
    region,
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    SUM(revenue) AS total_revenue,
    SUM(profit)  AS total_profit
FROM sales_data
GROUP BY region, DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY region, month;

-- 7. Underperforming segments (region+category combos below overall avg margin)
SELECT
    region,
    category,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(profit) / SUM(revenue) * 100, 2) AS profit_margin_pct
FROM sales_data
GROUP BY region, category
HAVING profit_margin_pct < (
    SELECT SUM(profit) / SUM(revenue) * 100 FROM sales_data
)
ORDER BY profit_margin_pct ASC;
