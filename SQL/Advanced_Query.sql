# --------------------------------------- Advanced Business Analysis ------------------------------------------
# 1) Rank customers based on total spending.
SELECT 
    c.customer_id,
    c.name,
    SUM(o.order_value) AS total_spending,
    RANK() OVER (
        ORDER BY SUM(o.order_value) DESC
    ) AS customer_rank
FROM customer c
JOIN orders o 
    ON o.customer_id = c.customer_id
GROUP BY 
    c.customer_id,
    c.name;

# 2) Find top 10% highest spending customers.
SELECT *
FROM (
    SELECT 
        c.customer_id,
        c.name,
        SUM(o.order_value) AS total_spending,

        PERCENT_RANK() OVER (
            ORDER BY SUM(o.order_value) DESC
        ) AS customer_percentage

    FROM customer c
    JOIN orders o 
        ON o.customer_id = c.customer_id

    GROUP BY 
        c.customer_id,
        c.name
) t1
WHERE customer_percentage <= 0.10;

# 3) Find month-over-month revenue growth.
with monthly_revenue as (SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(order_value) AS total_revenue
FROM
    orders
GROUP BY YEAR(order_date) , MONTH(order_date)
)
SELECT 
    month,
    total_revenue,

    LAG(total_revenue) OVER (
        ORDER BY month
    ) AS previous_month_revenue,

    ROUND(
        (
            total_revenue - LAG(total_revenue) OVER (ORDER BY month)
        ) * 100.0 /
        LAG(total_revenue) OVER (ORDER BY month),
        2
    ) AS mom_growth_percentage

FROM monthly_revenue;

# 4) Find delivery partners with highest average delay.
select 
  delivery_partner_id, 
  avg(delivery_delay) as Average_Delay, 
  Rank() over(
    order by 
      avg(delivery_delay) desc
  ) 
from 
  delivery 
group by 
  delivery_partner_id 
order by 
  Average_Delay desc;

# 5) Find restaurants with rating above overall average rating.
SELECT 
    restaurant_id, name, rating
FROM
    restaurants
WHERE
    rating > (SELECT 
            AVG(rating)
        FROM
            restaurants);

# 6) Find customers whose total spending is above total average customer spending.
with 
  customer_spending as (
    select 
      c.customer_id, 
      c.name, 
      sum(o.order_value) as total_spending 
    from 
      customer c 
      join orders o on c.customer_id = o.customer_id 
    group by 
      c.customer_id, 
      c.name
  ) 
select 
  * 
from 
  customer_spending 
where 
  total_spending > (
    select 
      avg(total_spending) 
    from 
      customer_spending
  ) 
order by 
  total_spending desc;

# 7) Find top restaurant in each city.
WITH restaurant_revenue AS (
    SELECT 
        r.restaurant_id,
        r.city,
        r.name,
        SUM(o.order_value) AS total_revenue
    FROM restaurants r
    JOIN orders o 
        ON o.restaurant_id = r.restaurant_id
    GROUP BY 
        r.restaurant_id,
        r.city,
        r.name
)

SELECT *, RANK() OVER (
        PARTITION BY
            city
        ORDER BY total_revenue DESC
    ) AS city_rank
FROM restaurant_revenue;
# 8) Find daily revenue trend.
with 
  daily_revenue as (
    select 
      year(order_date) as year, 
      month(order_date) as month, 
      day(order_date) as day, 
      sum(order_value) as Day_revenue 
    from 
      orders 
    group by 
      year(order_date), 
      month(order_date), 
      day(order_date)
  ) 
select 
  * 
from 
  daily_revenue 
order by 
  year, 
  month, 
  Day;
