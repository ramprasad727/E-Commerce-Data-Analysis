create database ecommerce;
use ecommerce;
show databases;

select * from ecommerce_table;

#Total Orders
select count(*) as total_Orders from ecommerce_table;

#Total Sales
select sum(Net_Amount) as total_sales from ecommerce_table;

#Top Product
select Product,sum(Net_Amount) as Sales from ecommerce_table
group by Product order by Sales desc;

#which category has more sales
select Category,sum(Net_amount)as sales from ecommerce_table
group by Category order by sales desc ;

#Top Cities and count
select City, count(Order_ID) as count from ecommerce_table
group by City order by count desc ;

#Top Cities and total amount
select City,sum(Net_Amount) as Amount from ecommerce_table
group by City order by Amount desc ;

#Monthly Sales
select Month,sum(Net_Amount) as Sales from ecommerce_table
group by Month ;

#Highest Profit
select product,sum(profit) as profits from ecommerce_table
group by product order by profits desc;

#Payment Mode Distribution
select payment_mode,count(*) as count from ecommerce_table
group by payment_mode order by count desc;

select * from ecommerce_table where order_status='cancelled';







