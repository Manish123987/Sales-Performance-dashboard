<img width="1903" height="900" alt="{C473DFB9-4B9D-4592-B847-1BB0256036FB}" src="https://github.com/user-attachments/assets/9568bee7-0229-4865-9b0c-89daa34bfffb" />
# Sales Performance Dashboard

An interactive sales analytics dashboard tracking revenue, profit margin, and growth across regions and product categories — with live cross-filtering (click any region to filter the entire view).

**[View the live dashboard](./index.html)** — open `index.html` in any browser, or enable GitHub Pages on this repo for a hosted link.

## Overview

This project analyzes two years (2023–2024) of retail transaction data to surface KPIs and trends that support sales strategy decisions: which regions and categories drive revenue, how margins vary, and where YoY growth is coming from.

The dashboard is built as a standalone HTML/JS app so it's viewable directly on GitHub or via GitHub Pages — no software required. A SQL layer (`sql/queries.sql`) reproduces the same aggregations that would sit behind a Power BI / DAX model.

## Features

- **KPI cards** — total revenue, total profit, profit margin, YoY growth
- **Monthly revenue & profit trend** — 24-month time series
- **Region cross-filter** — click a region bar (or chip) to filter every chart and KPI to that region, mirroring a Power BI slicer
- **Category breakdown** — revenue share by product category
- **Top products ranking** — by revenue, with unit volume

## Tools Used

SQL (aggregation & extraction) · JavaScript / Chart.js (visualization) · Python (data generation & pre-aggregation)

## Key Insights

- Home & Kitchen is the top-revenue category, though Electronics and Apparel move more total units at a lower price point
- Revenue is fairly evenly split across all 5 regions (each ~20% of total), with East and Central slightly ahead
- November–December show a consistent seasonal lift (~30%+ above monthly average) across all regions
- 2024 revenue grew ~13% year-over-year over 2023

## Repo Structure

```
sales-performance-dashboard/
├── index.html              # Interactive dashboard (open directly in browser)
├── sales_data.csv          # Raw transaction-level dataset (4,424 rows)
├── dashboard_data.json      # Pre-aggregated data powering the dashboard
└── sql/
    └── queries.sql          # SQL used for aggregation/extraction (region, category, YoY, trend)
```

## Dataset

Synthetic retail transaction data generated for this project: date, region, category, product, units, revenue, cost, and profit across 5 regions and 4 categories, Jan 2023–Dec 2024. Structured to mirror a real e-commerce sales dataset for demonstration purposes.

## Notes

The original version of this project was built in Power BI (DAX measures, slicers, drill-through pages). This repo version reproduces the same analytical logic and interactivity in a portable, dependency-free format for easy viewing on GitHub.
