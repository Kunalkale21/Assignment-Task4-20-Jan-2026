create database salesdata;

create table office_sales(
order_id varchar(50),
order_date varchar(50),
customer_name varchar(100),
category varchar(50),
sales decimal(10,2),
profit decimal(10,2),
region varchar(50)
);

select * from office_sales limit 10;

select count(*) from office_sales;

select * from office_sales
where category = 'Technology'
order by sales desc;

select region, sum(sales) as total_revenue,
AVG(profit) as avg_profit
from office_sales
group by region;

select category, sum(sales) as total_sales
from office_sales
group by category
having total_sales>10000;

select * from office_sales
where order_date between '29-09-2011' and '14-10-2014';

select * from office_sales
where customer_name like'A%';