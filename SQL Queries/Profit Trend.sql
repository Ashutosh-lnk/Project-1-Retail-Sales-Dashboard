--Profit Trend
create view [Profit Trend] as
select year(Order_date) Year, month(Order_date) Month,Datename(MONTH,Order_date) month_name, round(sum(Profit),0) Profit_Over_Time 
from Orders
group by year(Order_date),month(Order_date),Datename(MONTH,Order_date)