-- A. 国家级营收
SELECT c.country,
       ROUND(SUM(o.amount),2) AS revenue,
       COUNT(DISTINCT c.customer_id) AS users
FROM customers c
JOIN orders o USING (customer_id)
GROUP BY 1
ORDER BY revenue DESC;

-- B. 月度营收
SELECT strftime(o.order_date, '%Y-%m') AS ym,
       ROUND(SUM(o.amount),2) AS revenue
FROM orders o
GROUP BY 1
ORDER BY 1;
