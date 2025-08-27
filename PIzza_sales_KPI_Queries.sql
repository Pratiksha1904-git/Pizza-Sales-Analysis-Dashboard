CREATE TABLE pizza_sale (
    pizza_id          INTEGER,
    order_id          INTEGER,
    pizza_name_id     TEXT,
    quantity          INTEGER,
    order_date        DATE,
    order_time        TIME,
    unit_price        NUMERIC(5,2),
    total_price       NUMERIC(6,2),
    pizza_size        CHAR(10),
    pizza_category    TEXT,
    pizza_ingredients TEXT,
    pizza_name        TEXT
);

copy pizza_sale
FROM 'C:\Users\91960\OneDrive\Desktop\pizza_sales.csv'
DELIMITER ','
CSV HEADER
QUOTE '"';

--- KPI QUERIES
-- Total Revenue:The sum of the total price of all pizza orders.
select sum(total_price) as total_revenue from pizza_sale;

-- Average order value:The avg amount spent per order, calculated by dividing the total revenue by the number of orders
select sum(total_price)/ count(distinct order_id) as avg_order_value from pizza_sale;

--Total pizzas sold: the sum of the quantities of all pizzas sold
select sum(quantity) as total_pizza_sold from pizza_sale;

--Total orders: The total number of order placed
select count(distinct order_id) as total_order from pizza_sale;

-- Average pizzas per order: the avg no of pizzas sold per order, calculated by dividing the total no. of pizzas sold by the total no. of orders
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sale;



