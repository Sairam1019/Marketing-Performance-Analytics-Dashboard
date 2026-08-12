-- ROI by Channel
SELECT channel,
       ROUND(SUM(ad_spend),2) AS Total_Ad_Spend,
       ROUND(SUM(sales_revenue),2) AS Total_Revenue,
       ROUND(
           ((SUM(sales_revenue) - SUM(ad_spend)) / SUM(ad_spend)) * 100,
           2
       ) AS ROI_Percentage
FROM marketing_data
GROUP BY channel
ORDER BY ROI_Percentage DESC;

-- Channel Performance Summary
SELECT channel,
       COUNT(*) AS total_campaigns,
       ROUND(SUM(sales_revenue),2) AS total_revenue,
       ROUND(SUM(ad_spend),2) AS total_spend,
       ROUND(AVG(click_through_rate),4) AS avg_ctr,
       ROUND(AVG(customer_lifetime_value),2) AS avg_clv
FROM marketing_data
GROUP BY channel
ORDER BY total_revenue DESC;

-- Revenue per Rupee of Ad Spend
SELECT channel,
       ROUND(SUM(sales_revenue) / SUM(ad_spend),2) AS revenue_per_rupee
FROM marketing_data
GROUP BY channel
ORDER BY revenue_per_rupee DESC;

-- Revenue by Discount Percentage
SELECT ROUND(discount_rate * 100,0) AS discount_percentage,
       ROUND(AVG(sales_revenue),2) AS avg_revenue
FROM marketing_data
GROUP BY ROUND(discount_rate * 100,0)
ORDER BY discount_percentage;

-- Revenue by Campaign Duration
SELECT campaign_duration_days,
       COUNT(*) AS campaigns,
       ROUND(AVG(sales_revenue),2) AS avg_revenue
FROM marketing_data
GROUP BY campaign_duration_days
ORDER BY campaign_duration_days;
