-- A. 按日累积营收
SELECT DATE(order_date) AS d,
       ROUND(SUM(amount),2) AS daily_rev,
       ROUND(SUM(SUM(amount)) OVER (ORDER BY DATE(order_date)),2) AS cum_rev
FROM orders
GROUP BY 1
ORDER BY 1;

-- B. Top-N 顾客按营收
SELECT customer_id,
       ROUND(SUM(amount),2) AS revenue,
       ROW_NUMBER() OVER (ORDER BY SUM(amount) DESC) AS rnk
FROM orders
GROUP BY 1
QUALIFY rnk <= 5
ORDER BY rnk;
