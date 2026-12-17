-- Branch analysis 
SELECT DATABASE();
USE banking_customer_analytics;

-- Which branches generate the highest revenue?
select Region, 
       sum(Firm_Revenue) as total_revenue_region 
from bank_data 
group by Region
order by total_revenue_region desc; 

select Region, 
       count(*) as revenue_region1 
from bank_data 
group by Region
order by revenue_region1 desc;

select Branch_ID, City, Region, 
       sum(Firm_Revenue) as revenue_branch
from bank_data 
group by Region, Branch_ID, City
order by revenue_branch desc;

-- Which branches are most profitable?
select Branch_ID, City, Region, 
       sum(Profit_Margin) as profit 
from bank_data
group by Region, City, Branch_ID
order by profit desc
limit 20;

-- How does branch performance vary by region?
select Region, 
       avg(Profit_Margin) as profit_margin, 
       sum(Firm_Revenue) as revenue, 
       sum(Expenses) as total_expenses
from bank_data
group by Region 
order by profit_margin, revenue, total_expenses desc
limit 10;

-- Which branches have high expense relative to revenue?
select Region, City, Branch_ID, 
       (Expenses/Firm_Revenue)*100 as ratio_expenses_revenue
from bank_data
where Firm_Revenue is not null 
   and Firm_Revenue <>0
group by Region, City, Branch_ID
order by ratio_expenses_revenue desc; 

