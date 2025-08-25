-- A. 从最近一次 visit 到 purchase 的天数
WITH last_visit AS (
  SELECT customer_id, MAX(event_date) AS last_visit_dt
  FROM events
  WHERE event_type='visit'
  GROUP BY 1
),
purchase AS (
  SELECT customer_id, MIN(event_date) AS purchase_dt
  FROM events
  WHERE event_type='purchase'
  GROUP BY 1
)
SELECT l.customer_id,
       DATE_DIFF('day', l.last_visit_dt, p.purchase_dt) AS days_from_visit_to_purchase
FROM last_visit l
JOIN purchase p USING (customer_id)
ORDER BY 2;

-- B. 按注册月份的 cohort 表
WITH f AS (
  SELECT customer_id, MIN(signup_date) AS signup_dt FROM customers GROUP BY 1
),
o AS (
  SELECT customer_id, strftime(order_date,'%Y-%m') AS order_ym FROM orders
)
SELECT strftime(f.signup_dt, '%Y-%m') AS cohort,
       o.order_ym,
       COUNT(DISTINCT o.customer_id) AS active_users
FROM f JOIN o USING (customer_id)
GROUP BY 1,2
ORDER BY 1,2;
