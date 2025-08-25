-- A. 每位客户的订单数与总额
SELECT c.customer_id,
       COUNT(o.order_id) AS orders,
       ROUND(SUM(COALESCE(o.amount,0)),2) AS revenue
FROM customers c
LEFT JOIN orders o USING (customer_id)
GROUP BY 1
ORDER BY revenue DESC;

-- B. 最近一次订单日期
SELECT c.customer_id,
       MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o USING (customer_id)
GROUP BY 1
ORDER BY last_order_date DESC NULLS LAST;
