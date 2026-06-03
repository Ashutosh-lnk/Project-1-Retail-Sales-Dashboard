--  Sales trend over time
create view [Sales Trend] as
select year(Order_date) Year, month(Order_date) Month,Datename(MONTH,Order_date) month_name, round(sum(Sales),0) Sales_Over_Time 
from Orders
group by year(Order_date),month(Order_date),Datename(MONTH,Order_date)
