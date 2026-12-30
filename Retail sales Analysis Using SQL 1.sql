---SQL Retail Analysis Project
---Database: Retail

---1) Create Table
Drop Table if exists retail_sales;

Create Table retail_sales(

  Transaction_id INt Primary key,
  sale_date Date ,
  sale_time Time,
  customer_id INT,
  gender Varchar(15),
  age INT ,
  Category Varchar (15),
  price_per_unit FLOAT,
  quantity INT,
  cogs Float ,
  taotal_sale float );

  ---View the Table 

  select*from retail_sales;


  ----2) Data Cleaning 
  Select *from retail_sales
  where transaction_id is null

  Select *from retail_sales
  where sale_date is null

select *from retail_sales
where transaction_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or taotal_sale is null;


---Delet rows containing null values or blank strings 
---in text columns 


delete from retail_sales
where transaction_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or taotal_sale is null;

select*from retail_sales;


---Replace M with Male anf F with Female

Select Distinct gender 
from retail_sales;

  Update retail_sales
  set gender='Male'
  where gender ='M';

   Update retail_sales
  set gender='Female'
  where gender ='F';


  ---Verify cleaned Data 
  select*from retail_sales;

----Data Analysis & Business Questions 

---1) Retrieve all columns for sales made on November 5, 2022.

Select*from retail_sales
where sale_date ='2022-11-05';

---2) Retrieve all transactions where the category is 
---clothing ,quantity sold is greater than 2,
---and the transaction occured in November 2022.

select *from retail_sales
where category ='Clothing'

and quantity >2
and sale_date>='2022-11-01'
and sale_date<'2022-12-01'
order by quantity ;


----3) Calculate total sales revenue and the total number
----of transaction for each product category .

select category,
sum(taotal_sale) as net_sales,
count(transaction_id) as total_orders
from retail_sales
group by category ;


---4) Find the avarage age of customers who purchase
---products from the Beauty category 

Select
round(avg (age),2) as avg_customer_age
from retail_sales
where category ='Beauty';

---5) Reteieve all transaction where total sales 
---exceeded 1000.

select *from retail_sales;


select*from retail_sales
where taotal_sale>1000
order by taotal_sale Desc;

---6) Calculate the total number of transaction 
---made by each gender in each product category .

select
   category ,
   gender,
   count(transaction_id) as total_transactions
   from retail_sales
   group by category ,gender;

---7)calculate total monthly sales for each year
---and identify the best -selling month in each year.

With monthly_sales as (
select extract(year from sale_date)as year ,
extract(Month from sale_date)as Month,
sum(taotal_sale) as taotal_sales,
rank()over(partition by extract(year from sale_date) order by sum(taotal_sale)DEsc
) as rnk
from retail_sales
group by 1,2
)

select*from
monthly_sales
where rnk =1;




---8)Identify the top 5 customers based on 
---their highest total sales.
select
customer_id,
sum(taotal_sale) as total_sales
from retail_sales
group by customer_id

order by total_sales Desc
limit 5 ;


---9) Calculate the number of unique customers
---who purchased products from each category .
select
category ,
count(Distinct customer_id) as unique_customers
from retail_sales
group by category 
order by unique_customers desc;


---10) Categorize transactions into Morning,Afternoon, 
---and Evening shifts and count the orders in each shift.

---Morning :Before 12:00 PM
---Afternoon:12:00 PM to before 6:00 PM
---Evening : 6:00 PM onward 

select
case
  when sale_time<'12:00:00' then 'Morning '
  when sale_time<'18:00:00' then 'Afternoon'
  else 'Evening '
  End as shift ,
  Count(*) as total_orders
  from retail_sales
  group by shift
  order by total_orders desc;







