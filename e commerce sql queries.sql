SELECT * FROM ecommerce.`e-commerce sales da(in)`;

select product_name,
sum(profit) as total_profit
from ecommerce_sales
group by product_name
order by total_profit desc 
limit 10;

select customer_name, 
sum(sales) as total_sales
from ecommerce_sales
group by customer_name
order by total_sales desc
limit 10;

select region,
sum(sales) as total_sales
from ecommerce_sales
group by region
order by total_sales desc;

select category,
avg (profit) as avg_total_profit
from ecommerce_sales
group by category
order by avg_total_profit desc;

select category,
avg(discount) as avg_disc
from ecommerce_sales
group by category
order by avg_disc
limit 1;

select *
from ecommerce_sales
where profit<0;

select date_format(order_date, '%y-%m') as month_yr,
sum(sales) as total_sales
from orders
group by month_yr
order by month_yr;

select segment ,
sum(sales) as total_sales
group by segment
order by total_sales desc;

select sub_category,
sum(sales) as total_sales
from orders
group by sub_category
order by total_sales desc
limit 10;

select ship_mode,
count(*) as total_orders,
sum(sales) as total_sales
from orders
group by ship_mode
order by total_orders desc;