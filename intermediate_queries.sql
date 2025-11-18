-- intermediate_queries.sql
USE pizzahut;

-- 6) Total quantity ordered per category
SELECT pt.category, SUM(od.quantity) AS total_quantity
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY pt.category
ORDER BY total_quantity DESC;

-- 7) Orders distribution by hour
SELECT HOUR(o.order_time) AS hour_of_day, COUNT(*) AS orders_count
FROM orders o
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 8) Number of pizza variants per category
SELECT pt.category, COUNT(DISTINCT pt.pizza_type_id) AS pizza_variants_count
FROM pizza_types pt
GROUP BY pt.category
ORDER BY pizza_variants_count DESC;

-- 9) Average pizzas ordered per day
SELECT ROUND(AVG(daily_qty),2) AS avg_pizzas_per_day
FROM (
    SELECT DATE(o.order_time) AS order_date, SUM(od.quantity) AS daily_qty
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    GROUP BY DATE(o.order_time)
) daily;

-- 10) Top 3 pizza types by revenue
SELECT pt.name AS pizza_name, ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY pt.name
ORDER BY revenue DESC
LIMIT 3;
