-- Customer purchasing behavior summary
SELECT
    c.customer_id,
    c.city,
    c.gender,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount),2) AS total_spend,
    ROUND(AVG(t.amount),2) AS avg_order_value,
    MAX(t.transaction_date) AS last_purchase_date
FROM customers c
LEFT JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.city, c.gender
ORDER BY total_spend DESC;

-- Spend by category
SELECT category, COUNT(*) AS orders, ROUND(SUM(amount),2) AS revenue
FROM transactions
GROUP BY category
ORDER BY revenue DESC;

-- City-level customer value
SELECT c.city, COUNT(DISTINCT c.customer_id) AS customers, ROUND(SUM(t.amount),2) AS revenue
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.city
ORDER BY revenue DESC;
