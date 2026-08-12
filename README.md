# Marketing Performance & Revenue Analytics

## Project Overview

Marketing Performance & Revenue Analytics is a data analytics project built to evaluate marketing performance, revenue generation, channel efficiency, customer segments, and business trends.

The project uses **Excel, MySQL, and Power BI** to clean, analyze, and visualize marketing data through an interactive three-page dashboard.

## Business Objectives

- Analyze overall revenue and advertising spend.
- Measure marketing efficiency using ROI.
- Compare marketing channels by revenue, ROI, and CTR.
- Identify high-performing regions and product categories.
- Analyze customer segments and Customer Lifetime Value (CLV).
- Explore relationships between ad spend, discounts, market reach, and revenue.
- Present the findings through an interactive Power BI dashboard.

## Tools & Technologies

- **Excel** — data cleaning and preparation
- **MySQL** — data storage, cleaning, KPI calculations, and business analysis
- **Power BI** — interactive dashboard and data visualization
- **DAX** — Power BI measures and calculated metrics
- **Git/GitHub** — project version control and portfolio presentation

## Dataset

The dataset contains marketing and campaign-level information including:

- ID
- Date
- Region
- Channel
- Product Category
- Customer Segment
- Ad Spend
- Price
- Discount Rate
- Market Reach
- Impressions
- Click-Through Rate (CTR)
- Competition Index
- Seasonality Index
- Campaign Duration
- Customer Lifetime Value (CLV)
- Sales Revenue

## Data Cleaning

Data validation and cleaning were performed before analysis.

Key cleaning steps included:

- Converting imported date values into a usable date format.
- Checking distinct region values for inconsistencies.
- Correcting region spelling variations such as `north`, `norht`, and `nort` to `North`.
- Correcting the channel spelling `Socail Media` to `Social Media`.
- Verifying cleaned categorical values before analysis.

The SQL cleaning work is organized in:

```text
SQL/02_data_cleaning.sql
```

## SQL Analysis

The SQL work is organized into five files:

```text
SQL/
├── 01_database_setup.sql
├── 02_data_cleaning.sql
├── 03_kpi_queries.sql
├── 04_business_analysis.sql
└── 05_advanced_analysis.sql
```

### Key SQL Analysis

The project includes queries for:

- Total Revenue
- Total Ad Spend
- Average CTR
- Average Customer Lifetime Value
- Overall ROI
- Revenue by Region
- Revenue by Channel
- Revenue by Product Category
- Revenue by Customer Segment
- Average CLV by Customer Segment
- ROI by Channel
- Channel Performance
- Revenue per Rupee of Ad Spend
- Monthly Revenue Trends
- Discount Rate vs Average Revenue
- Campaign Duration vs Average Revenue
- Top and lowest revenue records

## Power BI Dashboard

The Power BI report contains **three pages**.

### Page 1 — Marketing Performance & Revenue Analytics

The executive overview provides:

- Total Revenue
- Total Ad Spend
- ROI
- Average CTR
- Average CLV
- Monthly Revenue Trend
- Revenue by Region
- Revenue by Product Category
- Revenue by Channel

### Page 2 — Marketing Performance Analysis

This page focuses on marketing channel and customer performance:

- ROI by Channel
- Ad Spend vs Revenue
- CTR by Channel
- Revenue by Customer Segment

Interactive slicers:

- Region
- Channel
- Date

### Page 3 — Business Insights & Recommendations

This page provides deeper business analysis:

- Revenue by Product Category & Customer Segment
- Average CLV by Customer Segment
- Discount Rate vs Revenue
- Market Reach vs Revenue

## Key Metrics

The dashboard includes measures for:

- Total Revenue
- Total Ad Spend
- ROI %
- Average CTR
- Average CLV

The overall ROI calculation is based on revenue generated relative to advertising spend.

## Key Business Insights

The dashboard is designed to help identify:

- Which regions generate the highest revenue.
- Which marketing channels generate the strongest revenue and ROI.
- Which customer segments contribute the most revenue.
- Which customer segments have higher average CLV.
- How product categories perform across customer segments.
- Whether ad spend and market reach show a visible relationship with revenue.
- How discount rates relate to average revenue.

## Project Structure

```text
Marketing-Performance-Analytics/
│
├── Excel/
│   └── marketing_data_cleaned.xlsx
│
├── SQL/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_kpi_queries.sql
│   ├── 04_business_analysis.sql
│   └── 05_advanced_analysis.sql
│
├── PowerBI/
│   └── Marketing_Performance_Analytics.pbix
│
├── Screenshots/
│   ├── page1.png
│   ├── page2.png
│   └── page3.png
│
└── README.md
```

## Project Outcome

The project combines data cleaning, SQL analysis, DAX-based KPI development, and Power BI visualization into a single marketing analytics workflow.

It demonstrates practical skills in:

**Excel → SQL → Data Analysis → DAX → Power BI → Business Insights**

## Author

**Sai Ram**


