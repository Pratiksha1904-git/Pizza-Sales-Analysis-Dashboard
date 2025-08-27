---CHARTS REQUIREMENT
-- Daily trend for total order: 
SELECT 
    TO_CHAR(order_date, 'Day') AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sale
GROUP BY TO_CHAR(order_date, 'Day');

--Monthly trend for total_order:
select to_char(order_date,'Month') as order_month,
count(distinct order_id) as total_order
from pizza_sale
group by to_char(order_date, 'Month'); 

-- Percentage of sales by pizza category:
SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sale) AS DECIMAL(10,2)) AS PCT
FROM pizza_sale
GROUP BY pizza_category

-- Percentage of sales by pizza size:
SELECT pizza_size, 
       CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_revenue,
       CAST(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza_sale) AS DECIMAL(10,2)) AS pct
FROM pizza_sale
GROUP BY pizza_size
ORDER BY pizza_size;

-- Total pizza sold by pizza category:
select pizza_category,
sum(quantity) as total_quantity_sold
from pizza_sale
where extract(month from order_date) =2
group by pizza_category
order by total_quantity_sold desc;

--Top 5 Best Sellers by Revenue:
select pizza_name,
sum(total_price) as total_revenue
from pizza_sale group by pizza_name
order by total_revenue desc
limit 5;

-- Bottom 5 pizza by Revenue:
select pizza_name,
sum(total_price) as total_revenue
from pizza_sale group by pizza_name
order by total_revenue asc
limit 5;

-- Top 5 pizza by quantity:
select pizza_name,
sum(quantity) as total_pizza_sold
from pizza_sale
group by pizza_name
order by total_pizza_sold desc
limit 5;

-- Bottom 5 pizza by quantity:
select pizza_name,
sum(quantity) as total_pizza_sold
from pizza_sale
group by pizza_name
order by total_pizza_sold asc
limit 5;

--Top 5 pizza by total order:
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sale
GROUP BY pizza_name
ORDER BY Total_Orders DESC
limit 5;

-- Bottom 5 pizza by total orders:
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sale
GROUP BY pizza_name
ORDER BY Total_Orders ASC
limit 5;
