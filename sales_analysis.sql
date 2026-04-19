-- Problem 1:Calculate the total sales, total profit, and total quantity sold across the entire dataset.
Select sum(sales) as Total_Sales,SUM(quantity) as Units_Sold ,sum(profit) as Total_Profit 
from superstore_sales;
-- Problem 2:Find total sales and total profit for each region.----
SELECT REGION,
sum(sales) AS total_sales,
SUM(PROFIT) as total_profit 
FROM superstore_sales
GROUP BY REGION;
-- Problem 3:Calculate total sales for each product category.
select category,
sum(sales) as total_sales
FROM superstore_sales
GROUP BY category;
-- Problem 4:Find total sales and profit for each year and each month.
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS years_month,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY years_month DESC;

-- Problem 5:Find the top 10 customers based on total sales.
select customer_name,
sum(sales) as total_sales
 from superstore_sales
 group by customer_name
 order by sum(sales) desc
 limit 10;
 
 -- Problem 6:Find total number of orders placed in each region.
 select region,
 count(*) as total_number_of_orders
 from superstore_sales
 group by region;
 select * from superstore_sales;
 -- Problem 7:Calculate average sales per order.
 select order_id,
 avg(sales) from superstore_sales
 group by order_id;
 
 -- Problem 8:Find the top 5 products generating highest revenue.
 select	product_name,
 sum(sales) as total_sales 
 from superstore_sales
 group by product_name
 order by total_sales desc
 limit 5;
 
 -- Problem 9:Find total profit for each category and sub-category.
 select category,sub_category,
 sum(profit) as total_profit
 from superstore_sales
 group by category,sub_category
 order by category,sub_category;
 
 -- Problem 10:Find customers who placed more than 5 orders.
 SELECT customer_name,
       COUNT(order_id) AS total_orders
FROM superstore_sales
GROUP BY customer_name
HAVING total_orders > 5
ORDER BY total_orders DESC;


-- Problem 11:Rank products based on total sales (highest to lowest).

    SELECT 
        product_name,
        SUM(sales) AS total_sales,
        RANK() OVER (ORDER BY SUM(sales) DESC) AS rn
    FROM superstore_sales
    GROUP BY product_name;
    
-- Problem 12:Find the top 3 customers in each region based on total sales.
WITH top_customers AS
(SELECT customer_name,
region,
sum(sales) as total_sales,
rank () over(partition by region order by sum(sales) desc) as Ranking
from superstore_sales
group by customer_name,region
)
select * from top_customers where ranking<=3;

-- Problem 13:Calculate running total of sales over time.
SELECT 
    order_date,
    sales,
    SUM(sales) OVER (ORDER BY order_date) AS running_total_sales
FROM superstore_sales
ORDER BY order_date;



