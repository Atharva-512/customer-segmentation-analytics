-- Monthly active customers
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    COUNT(DISTINCT customer_id) AS active_customers
FROM transactions
GROUP BY month
ORDER BY month;

-- Repeat purchase rate
SELECT
    COUNT(DISTINCT CASE WHEN purchase_count > 1 THEN customer_id END) * 1.0 / COUNT(DISTINCT customer_id) AS repeat_rate
FROM (
    SELECT customer_id, COUNT(*) AS purchase_count
    FROM transactions
    GROUP BY customer_id
) t;

-- Campaign conversion / retention impact
SELECT
    campaign_name,
    channel,
    customers_reached,
    conversions,
    ROUND(conversions * 1.0 / customers_reached, 4) AS conversion_rate
FROM campaigns
ORDER BY conversion_rate DESC;
