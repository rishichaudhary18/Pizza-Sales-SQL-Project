-- basic_queries.sql
USE pizzahut;

-- 1) Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2) Total revenue from pizza sales
SELECT ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p ON od.pizza_id = p.pizza_id;

-- 3) Highest priced pizza (name and price)
SELECT pt.name AS pizza_name, p.price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;

-- 4) Most common pizza size ordered
SELECT p.size, SUM(od.quantity) AS total_ordered
FROM pizzas p
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_ordered DESC
LIMIT 1;

-- 5) Top 5 most ordered pizzas by quantity
SELECT pt.name AS pizza_name, SUM(od.quantity) AS total_quantity
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od ON p.pizza_id = od.pizza_id
GROUP BY pt.name
ORDER BY total_quantity DESC
LIMIT 5;
