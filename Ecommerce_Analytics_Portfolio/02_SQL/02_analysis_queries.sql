-- 1. Revenue, cost, profit, margin (Delivered orders only)
SELECT SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) AS revenue,
       SUM(oi.quantity*p.unit_cost) AS cost,
       SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) AS profit,
       100*SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost)/
       NULLIF(SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)),0) AS profit_margin_pct
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered';

-- 2. Monthly sales and profit
SELECT DATE_FORMAT(o.order_date,'%Y-%m') month,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) profit
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered' GROUP BY month ORDER BY month;

-- 3. Category performance
SELECT p.category, SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) profit
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered' GROUP BY p.category ORDER BY profit DESC;

-- 4. Discount bands
SELECT CASE WHEN oi.discount_rate=0 THEN 'No discount'
 WHEN oi.discount_rate<=0.10 THEN '0-10%'
 WHEN oi.discount_rate<=0.20 THEN '11-20%' ELSE 'Above 20%' END discount_band,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) profit
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered' GROUP BY discount_band ORDER BY discount_band;

-- 5. Regional ranking
WITH regional AS (SELECT r.region_name,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) profit
 FROM orders o JOIN regions r ON r.region_id=o.region_id
 JOIN order_items oi ON oi.order_id=o.order_id JOIN products p ON p.product_id=oi.product_id
 WHERE o.order_status='Delivered' GROUP BY r.region_name)
SELECT *, RANK() OVER(ORDER BY profit DESC) profit_rank FROM regional;

-- 6. Top customers
SELECT c.customer_id,c.customer_name,c.segment,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 COUNT(DISTINCT o.order_id) order_count
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON oi.order_id=o.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered' GROUP BY c.customer_id,c.customer_name,c.segment
ORDER BY revenue DESC LIMIT 20;

-- 7. Repeat customers
WITH customer_orders AS (SELECT customer_id,COUNT(DISTINCT order_id) order_count
 FROM orders WHERE order_status='Delivered' GROUP BY customer_id)
SELECT COUNT(*) customers, SUM(order_count>1) repeat_customers,
 ROUND(100*SUM(order_count>1)/COUNT(*),2) repeat_rate_pct FROM customer_orders;

-- 8. Return/cancel rate
SELECT order_status,COUNT(*) order_count,100*COUNT(*)/(SELECT COUNT(*) FROM orders) pct_orders
FROM orders GROUP BY order_status;

-- 9. Product profitability
SELECT p.product_name,p.category,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)) revenue,
 SUM(oi.quantity*p.unit_price*(1-oi.discount_rate)-oi.quantity*p.unit_cost) profit
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id JOIN products p ON p.product_id=oi.product_id
WHERE o.order_status='Delivered' GROUP BY p.product_id,p.product_name,p.category ORDER BY profit ASC;

-- 10. Customer cohort month (first purchase month)
WITH first_purchase AS (SELECT customer_id,MIN(order_date) first_date FROM orders
 WHERE order_status='Delivered' GROUP BY customer_id)
SELECT DATE_FORMAT(first_date,'%Y-%m') cohort_month,COUNT(*) cohort_customers
FROM first_purchase GROUP BY cohort_month ORDER BY cohort_month;
