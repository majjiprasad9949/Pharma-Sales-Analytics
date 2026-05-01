-- Create Database
CREATE DATABASE pharma_sales;

USE pharma_sales;

-- Create Sales Regions Table
CREATE TABLE sales_regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(100),
    target_revenue DECIMAL(12,2),
    num_representatives INT
);

-- Create Sales Transactions Table
CREATE TABLE sales_transactions (
    transaction_id INT PRIMARY KEY,
    region_id INT,
    representative_id INT,
    campaign_id VARCHAR(50),
    customer_segment VARCHAR(100),
    transaction_amount DECIMAL(12,2),
    deal_velocity_days INT,
    rep_activity_score INT,
    conversion_status VARCHAR(50),
    transaction_date DATE,
    FOREIGN KEY (region_id) REFERENCES sales_regions(region_id)
);

-- Top Performing Regions
SELECT
    sr.region_name,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN st.conversion_status = 'Converted' THEN 1 ELSE 0 END) AS conversions,
    ROUND(
        (SUM(CASE WHEN st.conversion_status = 'Converted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)),
        2
    ) AS conversion_rate,
    ROUND(SUM(st.transaction_amount), 2) AS total_revenue
FROM sales_transactions st
JOIN sales_regions sr
ON st.region_id = sr.region_id
GROUP BY sr.region_name
ORDER BY conversion_rate DESC;

-- Underperforming Regions
SELECT
    sr.region_name,
    ROUND(AVG(st.rep_activity_score), 2) AS avg_activity,
    ROUND(AVG(st.deal_velocity_days), 2) AS avg_velocity
FROM sales_transactions st
JOIN sales_regions sr
ON st.region_id = sr.region_id
GROUP BY sr.region_name
ORDER BY avg_activity ASC;

-- Campaign ROI
SELECT
    campaign_id,
    ROUND(SUM(transaction_amount), 2) AS revenue_generated,
    COUNT(*) AS total_conversions
FROM sales_transactions
WHERE conversion_status = 'Converted'
GROUP BY campaign_id
ORDER BY revenue_generated DESC;