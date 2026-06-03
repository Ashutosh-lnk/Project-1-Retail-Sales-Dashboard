--Monthly Sales Trend
create view MST as
select datename(MM,Order_Date) Month,round(sum(Sales),0) Total_sales from Orders 
group by datename(MM,Order_Date) 