-- Total Revenue
SELECT SUM(sales_revenue) AS total_revenue
FROM marketing_data;

-- Total Ad Spend
SELECT SUM(ad_spend) AS total_ad_spend
FROM marketing_data;

-- Average CTR
SELECT ROUND(AVG(click_through_rate),4) AS avg_ctr
FROM marketing_data;

-- Average Customer Lifetime Value
SELECT ROUND(AVG(customer_lifetime_value),2) AS avg_clv
FROM marketing_data;

-- ROI Percentage
SELECT ROUND(
    ((SUM(sales_revenue) - SUM(ad_spend)) / SUM(ad_spend)) * 100,
    2
) AS ROI_Percentage
FROM marketing_data;

-- Revenue Per Impression
SELECT ROUND(
    SUM(sales_revenue) / SUM(impressions),
    4
) AS Revenue_Per_Impression
FROM marketing_data;

-- Average Revenue Per Campaign
SELECT ROUND(AVG(sales_revenue),2) AS Avg_Revenue_Per_Campaign
FROM marketing_data;

-- Average Campaign Duration
SELECT ROUND(AVG(campaign_duration_days),2) AS Avg_Campaign_Duration
FROM marketing_data;

-- Average Discount Percentage
SELECT ROUND(AVG(discount_rate) * 100,2) AS Avg_Discount_Percentage
FROM marketing_data;
