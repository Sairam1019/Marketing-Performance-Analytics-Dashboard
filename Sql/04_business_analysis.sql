-- Revenue by Region
SELECT region, ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY region
ORDER BY revenue DESC;

-- Revenue by Channel
SELECT channel, ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY channel
ORDER BY revenue DESC;

-- Revenue by Product Category
SELECT product_category, ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY product_category
ORDER BY revenue DESC;

-- Revenue by Customer Segment
SELECT customer_segment, ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY customer_segment
ORDER BY revenue DESC;

-- Average CLV by Customer Segment
SELECT customer_segment,
       ROUND(AVG(customer_lifetime_value),2) AS avg_clv
FROM marketing_data
GROUP BY customer_segment
ORDER BY avg_clv DESC;

-- Top 10 Revenue Records
SELECT id, channel, sales_revenue
FROM marketing_data
ORDER BY sales_revenue DESC
LIMIT 10;

-- Top 10 CTR Records
SELECT id, click_through_rate
FROM marketing_data
ORDER BY click_through_rate DESC
LIMIT 10;

-- Top 5 Regions by Revenue
SELECT region, ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY region
ORDER BY revenue DESC
LIMIT 5;

-- Customer Segment Performance
SELECT customer_segment,
       COUNT(*) AS campaigns,
       ROUND(SUM(sales_revenue),2) AS revenue,
       ROUND(AVG(customer_lifetime_value),2) AS avg_clv
FROM marketing_data
GROUP BY customer_segment
ORDER BY revenue DESC;

-- Top Revenue Records with Details
SELECT id, region, channel, product_category, sales_revenue
FROM marketing_data
ORDER BY sales_revenue DESC
LIMIT 10;

-- Lowest Revenue Records
SELECT id, region, channel, sales_revenue
FROM marketing_data
ORDER BY sales_revenue
LIMIT 10;

-- Monthly Revenue Trend
SELECT YEAR(date) AS year,
       MONTHNAME(date) AS month,
       ROUND(SUM(sales_revenue),2) AS revenue
FROM marketing_data
GROUP BY YEAR(date), MONTH(date), MONTHNAME(date)
ORDER BY YEAR(date), MONTH(date);
