-- Transaction analysis 

SELECT DATABASE();
USE banking_customer_analytics;

-- What is the total transaction amount by account type? 
select Account_Type, 
       sum(Transaction_Amount) as total
from transaction_data
group by Account_Type
order by total desc
limit 10; 

-- Which months have the highest transaction activity?
select count(Transaction_Amount) as highest_transaction, 
       monthname(Transaction_Date) as month_transaction
from transaction_data
group by month_transaction
order by highest_transaction desc; 

-- month/ year result 
select count(Transaction_Amount) as highest_transaction, 
       date_format(Transaction_Date,'%Y-%m') as month_year
from transaction_data
group by month_year
order by highest_transaction desc;

-- Which customer segments generate the highest transaction values?
select   customer_data.Customer_Type,
       sum(transaction_data.Transaction_Amount) as total
       from customer_data
inner join transaction_data
on customer_data.Customer_ID = transaction_data.Customer_ID
group by customer_data.Customer_Type
order by total desc;

-- How does the average transaction amount vary by region?
select customer_data.Region, 
       avg(transaction_data.Transaction_Amount)  as average_amount
from customer_data
inner join transaction_data
on customer_data.Customer_ID = transaction_data.Customer_ID
group by customer_data.Region 
order by average_amount desc; 

