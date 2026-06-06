# -------------------------------------------  Basic Business Queries ----------------------------------------------------------------------

# 1) Find total number of orders.
SELECT 
    COUNT(*) AS total_orders
FROM
    orders;

# 2) Find total revenue generated from delivered orders.
SELECT 
    SUM(order_value)
FROM
    orders
WHERE
    status = 'Delivered';

# 3) Show all cancelled orders.
SELECT 
    *
FROM
    orders
WHERE
    status = 'Cancelled';
# 4) Find average order value.
SELECT 
    AVG(order_value) AS average_order_value
FROM
    orders;

# 5) Find highest and lowest order value.
SELECT 
    MAX(order_value) AS Highest_order_value,
    MIN(order_value) AS Lowest_order_value
FROM
    orders;

# 6) Count total customers city-wise.
SELECT 
    city, COUNT(customer_id)
FROM
    customer
GROUP BY city;

# 7) Find total orders placed in each city.
SELECT 
    c.city, COUNT(o.order_id)
FROM
    orders o
        JOIN
    customer c ON c.customer_id = o.customer_id
GROUP BY c.city;

# 8) Find top 5 restaurants by revenue.
SELECT 
    r.name, SUM(order_value) AS Top_revenue_Generator
FROM
    orders o
        JOIN
    restaurants r ON r.restaurant_id = o.restaurant_id
GROUP BY r.name
ORDER BY Top_revenue_Generator DESC
LIMIT 5;

# 9) Find total successful and failed payments.
SELECT 
    payment_status, COUNT(payment_status)
FROM
    payment
WHERE
    payment_status IN ('Success' , 'Failed')
GROUP BY payment_status;

# 10) Find average restaurant rating city-wise.
SELECT r.name, c.city, AVG(r.rating) AS average_rating FROM restaurants r JOIN orders o ON o.restaurant_id = r.restaurant_id JOIN
customer c ON c.customer_id = o.customer_id GROUP BY r.name , c.city ORDER BY r.name;
