-- A. 最近30天的订单
WITH recent AS (
  SELECT * FROM orders
  WHERE order_date >= DATE '2025-02-27'
)
SELECT COUNT(*) AS cnt, ROUND(SUM(amount),2) AS revenue FROM recent;

-- B. 首购日期（每个客户第一单）
WITH first_order AS (
  SELECT customer_id, MIN(order_date) AS first_dt
  FROM orders GROUP BY 1
)
SELECT * FROM first_order ORDER BY first_dt;
