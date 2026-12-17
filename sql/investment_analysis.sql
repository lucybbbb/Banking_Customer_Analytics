SELECT DATABASE();
USE banking_customer_analytics;
-- Which investment types generate the highest investment amounts?
select Investment_Type, 
       sum(Investment_Amount) as total_investment
from transaction_data
group by Investment_Type 
order by total_investment desc; 

-- Which account types hold the highest balances?
select Account_Type, 
       sum(Total_Balance) as total_balance
from transaction_data
group by Account_Type
order by total_balance desc; 

-- Total_Balance varies across multiple records for the same customer. Its meaning is not documented, so
-- summing it by account type could result in double counting --> further investigation required 

-- How do investment preferences vary by customer type? 
select customer_data.Customer_Type, transaction_data.Investment_Type, 
       sum(transaction_data.Investment_Amount) as total_investment
from customer_data
inner join transaction_data
on customer_data.Customer_ID = transaction_data.Customer_ID
group by customer_data.Customer_Type, transaction_data.Investment_Type
order by total_investment desc; 

-- which investment types have the most recorded transactions within each customer segment

select  transaction_data.Investment_Type,
    count(DISTINCT customer_data.Customer_ID) as distinct_customers,
    count(transaction_data.Investment_Type)  as total_investments       
from customer_data
inner join transaction_data
on customer_data.Customer_ID = transaction_data.Customer_ID
group by transaction_data.Investment_Type
order by total_investments desc, distinct_customers; 

-- Which regions show the strongest investment activity?
select customer_data.Region, 
       sum(transaction_data.Investment_Amount) as total_investments
from transaction_data
inner join customer_data
on customer_data.Customer_ID = transaction_data.Customer_ID
group by Region
order by total_investments desc; 