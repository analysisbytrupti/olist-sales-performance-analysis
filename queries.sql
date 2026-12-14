select count(*) from orders;
SELECT order_status, count(*) as total_orders
FROM orders 
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.price), 2) AS revenue
FROM orders o
JOIN items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY revenue DESC;

SELECT customer_state, count(*) as total_customer
FROM customers
GROUP BY customer_state
ORDER BY total_customer DESC;

SELECT t.product_category_name_english AS category,
       ROUND(SUM(i.price), 2) AS revenue
FROM items i
JOIN products p ON i.product_id = p.product_id
JOIN category_translation t ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.price), 2) AS revenue
FROM orders o
JOIN items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;


SELECT c.customer_state,
       ROUND(SUM(i.price), 2) AS revenue
FROM orders o
JOIN items i ON o.order_id = i.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue DESC;


SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'Late' ELSE 'On time' END AS delivery,
       ROUND(AVG(r.review_score), 2) AS avg_review,
       COUNT(*) AS orders
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY delivery;


SELECT orders_placed, COUNT(*) AS customers
FROM (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS orders_placed
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  GROUP BY c.customer_unique_id
)
GROUP BY orders_placed
ORDER BY orders_placed;
