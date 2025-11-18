-- advanced_queries.sql
USE pizzahut;

-- 11) Category % contribution to total revenue
WITH total_rev AS (
    SELECT SUM(od.quantity * p.price) AS total_revenue
    FROM order_details od
    JOIN pizzas p ON od.pizza_id = p.pizza_id
),
category_rev AS (
    SELECT pt.category, SUM(od.quantity * p.price) AS revenue
    FROM pizza_types pt
    JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
    JOIN order_details od ON p.pizza_id = od.pizza_id
    GROUP BY pt.category
)
SELECT cr.category,
       ROUND(cr.revenue, 2) AS revenue,
       ROUND((cr.revenue / tr.total_revenue) * 100, 2) AS pct_of_total
FROM category_rev cr
CROSS JOIN total_rev tr
ORDER BY pct_of_total DESC;

-- 12) Cumulative revenue over time
WITH daily AS (
    SELECT DATE(o.order_time) AS order_date,
           SUM(od.quantity * p.price) AS daily_revenue
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    JOIN pizzas p ON od.pizza_id = p.pizza_id
    GROUP BY DATE(o.order_time)
)
SELECT order_date,
       ROUND(daily_revenue,2) AS daily_revenue,
       ROUND(SUM(daily_revenue) OVER (ORDER BY order_date),2) AS cumulative_revenue
FROM daily
ORDER BY order_date;

-- 13) Top 3 pizzas by revenue per category
WITH pizza_rev AS (
    SELECT pt.category,
           pt.name AS pizza_name,
           SUM(od.quantity * p.price) AS revenue
    FROM pizza_types pt
    JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
    JOIN order_details od ON p.pizza_id = od.pizza_id
    GROUP BY pt.category, pt.name
)
SELECT category, pizza_name, ROUND(revenue,2) AS revenue
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY revenue DESC) AS rn
    FROM pizza_rev
) ranked
WHERE rn <= 3
ORDER BY category, revenue DESC;
