# ----------------------------------------------------- Business Insight Queries ---------------------------------------------------------------
# 1) Does higher discount lead to more orders?
SELECT 
    discount_applied, COUNT(order_id) AS total_orders
FROM
    orders
GROUP BY discount_applied
ORDER BY discount_applied;

# 2) Which city has highest delivery delays?
SELECT 
    c.city, MIN(d.delivery_delay)
FROM
    customer c
        JOIN
    orders o ON o.customer_id = c.customer_id
        JOIN
    delivery d ON d.order_id = o.order_id
GROUP BY c.city;

# 3) Which customer segment generates maximum revenue?
SELECT 
    c.customer_segment, SUM(o.order_value) AS Segment_Revenue
FROM
    customer c
        JOIN
    orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY Segment_Revenue DESC
LIMIT 1;

# 4) Which restaurants are losing customers due to delays?
SELECT 
    r.name,
    
    COUNT(o.order_id) AS total_orders,
    
    SUM(
        CASE 
            WHEN d.delivery_delay > 0 THEN 1
            ELSE 0
        END
    ) AS delayed_orders,
    
    COUNT(DISTINCT o.customer_id) AS unique_customers,
    
    ROUND(
        SUM(
            CASE 
                WHEN d.delivery_delay > 0 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(o.order_id),
        2
    ) AS delay_percentage

FROM restaurants r

JOIN orders o
    ON r.restaurant_id = o.restaurant_id

JOIN delivery d
    ON o.order_id = d.order_id

GROUP BY r.name

ORDER BY delay_percentage DESC;

# 5) Is delivery delay correlated with cancellation?
SELECT 
    CASE
        WHEN d.delivery_delay > 0 THEN 'Delayed'
        ELSE 'On Time'
    END AS delivery_status,
    
    COUNT(*) AS total_orders,
    
    SUM(
        CASE
            WHEN o.status = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders

FROM orders o

JOIN delivery d
    ON o.order_id = d.order_id

GROUP BY delivery_status;

# 6) Which city has highest average order value?
SELECT 
    c.city, AVG(order_value) AS Average_Value
FROM
    customer c
        JOIN
    orders o ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY Average_Value DESC
LIMIT 1;

# 7) Find customers at risk of churn (inactive customers).
SELECT 
    c.customer_id,
    c.name,
    MAX(o.order_date) AS last_order_date,
    
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS inactive_days

FROM customer c

JOIN orders o
    ON c.customer_id = o.customer_id

GROUP BY c.customer_id, c.name

HAVING inactive_days > 90

ORDER BY inactive_days DESC;

# 8) Which restaurants should receive promotional boosts?
SELECT 
    r.restaurant_name,
    
    COUNT(o.order_id) AS total_orders,
    
    AVG(r.restaurant_rating) AS avg_rating,
    
    AVG(d.delivery_delay) AS avg_delay

FROM restaurants r

JOIN orders o
    ON r.restaurant_id = o.restaurant_id

JOIN delivery d
    ON o.order_id = d.order_id

GROUP BY r.restaurant_name

HAVING 
    total_orders < 100
    AND avg_rating >= 4
    AND avg_delay <= 10

ORDER BY avg_rating DESC, total_orders ASC;