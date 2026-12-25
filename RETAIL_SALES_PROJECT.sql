----SQL RETAIL SALES ANALYSIS PROJECT----
----DATABASE:retailsales


create table retail_sales
(
	transactions_id INT PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	price_per_unit FLOAT,
	quantity INT,
	cogs FLOAT,
	total_sale FLOAT
	
);


----view the data----

select*from retail_sales;



----data cleaning----
----check record containing NULL values----

select* from retail_sales
where 
        transactions_id IS NULL
		or sale_date IS NULL
		or sale_time IS NULL
		or customer_id IS NULL
		or gender IS NULL
		or age IS NULL
		or category IS NULL
		or quantity IS NULL
		or price_per_unit IS NULL
		or cogs IS NULL
		or total_sale IS NULL;


----delete rows containing NULL values or blank strings
----in text columns

delete  from retail_sales
where 
        transactions_id IS NULL
		or sale_date IS NULL
		or sale_time IS NULL
		or customer_id IS NULL
		or gender IS NULL
		or age IS NULL
		or category IS NULL
		or quantity IS NULL
		or price_per_unit IS NULL
		or cogs IS NULL
		or total_sale IS NULL;

select*from retail_sales;


----replace M with Male and F with Female----

select DISTINCT gender
from retail_sales;

update retail_sales
set gender ='Male'
where gender='M';

update retail_sales
set gender ='Female'
where gender='F';


----Q1.retrieve all columns for sales made on november 5,2022----

select * from retail_sales
where sale_date='2022-11-05';


---Q2.retrieve all transactions where the category is clothing,
---quantity sold is greater than 2,
---and the transaction occurred in november 2022

select * from retail_sales
 where category='Clothing'
 and quantity>2
 and sale_date>='2022-11-01'
 and sale_date<'2022-12-01'
 order by quantity;


----Q3.calcualte total sales revenue and the total number of transactions for each product category.

select category,
	sum(total_sale) as net_sales,
	count(transactions_id) as total_orders
	from retail_sales
	group by category;


----Q4.find the average age of customers who purchased products from the beauty category.

select *from retail_sales;

select 
round(avg(age),2) as avg_customer_age
from retail_sales
where category='Beauty';


----Q5.retrieve all transaction where total sales exceed 1000.

select *from retail_sales
where total_sale>=1000
order by total_sale ;


----Q6. calaculate the total number of transaction made by each gender in each product category.

select category,
       gender,
	   count(transactions_id) as total_transactions
from retail_sales
group by category ,gender;


----Q7.calcuate total monthly sales for each year and identify the best selling month in each year.

with monthly_sales as (
select 
	extract(year from sale_date) as year,
	extract(month from sale_date) as month,
	sum(total_sale) as total_sales,
	rank() over( partition by extract(year from sale_date) order by sum(total_sale) desc ) as rnk
	from retail_sales
	group by 1,2
)
select *from monthly_sales
where rnk=1;


----Q8.identify the top 5 customers based on their highest total_sales.

select 
	customer_id,
	sum(total_sale) as total_sales
	from retail_sales
	group by customer_id
	order by total_sales desc
	limit 5;


----Q9.calculate the number of unique customers who purchased products from each category.

select category, 
count(distinct customer_id) as unique_customers 
from retail_sales
group by category
order by unique_customers desc;


----Q10.categorize transaction into morning,afternoon,and evening shifts and count the orders in each shift.
----morning:before 12:00 pm
----afternoon:12:00 pm to before 6:00 pm
----evening:6:00 pm onwards

select *, 
	case
		when sale_time <'12:00:00' then 'morning'
		when sale_time <'18:00:00' then 'afternoon'
		else 'evening'
		end as shift
		from retail_sales ;



select 
	case
		when sale_time <'12:00:00' then 'morning'
		when sale_time <'18:00:00' then 'afternoon'
		else 'evening'
		end as shift,
		count(*) as total_orders
		from retail_sales 
		group by shift
		order by total_orders desc;


		
--------------------------------------END OF RETAIL SALES PROJECT---------------------------------------











