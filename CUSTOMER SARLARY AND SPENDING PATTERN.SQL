create database customers_spedingdb;


select * from `customers.dim`;

select * from `customers.spending facttable`;

#question 1 show the total spends for each customer 

select sum(spend) from `customers.spending facttable`;

#2. Show all customers who spent in the 'Electronics' category
select * from `dim_customers.sql`;
select * from `customers.spending facttable`;

select * from `customers.spending facttable`
where category = "Electronics";

 #3. Find the average spend for each payment type
select payment_type, round(avg(spend),2) from 
`customers.spending facttable`
group by payment_type;

# 4.List the total amount spent by each customer in the month of May.
select * from `dim_customers.sql`;
select * from `customers.spending facttable`;


# 4.List the total amount spent by each customer in the month of May.
 select `dim_customers.sql`.ï»¿customer_id,
 Month, avg_income from 
 `customers.spending facttable`
 inner join `dim_customers.sql`
 on `dim_customers.sql`.ï»¿customer_id = 
 `customers.spending facttable`.ï»¿customer_id
 where  Month = "May";
 
 
 #5. Get the number of customers in each occupation.
select * from `dim_customers.sql`;
select * from `customers.spending facttable`;


#5. Get the number of customers in each occupation.
select occupation, count(occupation)  "No of Customers"
from `dim_customers.sql`
group by occupation
order by count(occupation) desc;
