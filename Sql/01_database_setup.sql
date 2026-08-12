CREATE DATABASE marketing_analytics;
USE marketing_analytics;

SELECT DATABASE();

CREATE TABLE marketing_data (
    id INT PRIMARY KEY,
    date DATE,
    region VARCHAR(50),
    channel VARCHAR(50),
    product_category VARCHAR(100),
    customer_segment VARCHAR(50),
    ad_spend DECIMAL(10,2),
    price DECIMAL(10,2),
    discount_rate DECIMAL(5,4),
    market_reach INT,
    impressions INT,
    click_through_rate DECIMAL(6,4),
    competition_index DECIMAL(5,2),
    seasonality_index DECIMAL(5,2),
    campaign_duration_days INT,
    customer_lifetime_value DECIMAL(12,2),
    sales_revenue DECIMAL(12,2)
);

DESCRIBE marketing_data;
SELECT * FROM marketing_data;

SELECT COUNT(*) AS total_rows
FROM marketing_data;
