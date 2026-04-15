#Rank

SELECT 
    c.name,
    SUM(p.price * oi.quantity) AS total_spent,
    RANK() OVER (ORDER BY SUM(p.price * oi.quantity) DESC) AS rank_position
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.name;

#Running Total Revenue (Day wise)

SELECT 
    o.order_date,
    SUM(p.price * oi.quantity) AS daily_revenue,
    SUM(SUM(p.price * oi.quantity)) OVER (ORDER BY o.order_date) AS running_total
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY o.order_date;

#Top Product in Each Category

WITH product_sales AS (
    SELECT 
        p.category,
        p.product_name,
        SUM(oi.quantity) AS total_sold
    FROM Products p
    JOIN Order_Items oi ON p.product_id = oi.product_id
    GROUP BY p.category, p.product_name
)
SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY category ORDER BY total_sold DESC) AS rank_in_category
    FROM product_sales
) ranked
WHERE rank_in_category = 1;

#Customer Segementation

WITH customer_spending AS (
    SELECT 
        c.customer_id,
        c.name,
        SUM(p.price * oi.quantity) AS total_spent
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    GROUP BY c.customer_id, c.name
)
SELECT 
    name,
    total_spent,
    CASE 
        WHEN total_spent > 50000 THEN 'High Value'
        WHEN total_spent > 20000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS segment
FROM customer_spending;

#Month-over-Month Growth

WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(p.price * oi.quantity) AS revenue
    FROM Orders o
    JOIN Order_Items oi ON o.order_id = oi.order_id
    JOIN Products p ON oi.product_id = p.product_id
    GROUP BY month
)
SELECT 
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS previous_month,
    ROUND(
        ((revenue - LAG(revenue) OVER (ORDER BY month)) 
        / LAG(revenue) OVER (ORDER BY month)) * 100, 2
    ) AS growth_percentage
FROM monthly_sales;

# Customer Who never Ordered

SELECT name
FROM Customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id FROM Orders
);