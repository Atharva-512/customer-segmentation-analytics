-- Customer Lifetime Value (CLV) approximation
SELECT
    c.customer_id,
    COUNT(t.transaction_id) AS purchase_count,
    ROUND(SUM(t.amount),2) AS total_revenue,
    ROUND(AVG(t.amount),2) AS avg_order_value,
    DATEDIFF(MAX(t.transaction_date), MIN(t.transaction_date)) AS customer_age_days,
    ROUND(SUM(t.amount) / NULLIF(COUNT(DISTINCT YEAR(t.transaction_date)),0),2) AS estimated_annual_value
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_id
ORDER BY total_revenue DESC;

-- CLV tiering
SELECT
    customer_id,
    total_revenue,
    CASE
        WHEN total_revenue >= 1000 THEN 'High Value'
        WHEN total_revenue >= 400 THEN 'Mid Value'
        ELSE 'Low Value'
    END AS clv_segment
FROM (
    SELECT customer_id, SUM(amount) AS total_revenue
    FROM transactions
    GROUP BY customer_id
) AS rev;
