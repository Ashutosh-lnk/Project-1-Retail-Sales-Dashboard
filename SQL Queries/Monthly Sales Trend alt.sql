--Monthly Sales Trend

with MT as 
(select month(Order_Date) Month,round(sum(Sales),0) Total_sales from Orders group by MONTH(Order_Date)),
MN as (select month(Order_Date) Month, DATEName(MM,Order_Date) Month_Name from Orders)
select distinct MN.Month_Name,MT.Total_sales from MT join MN on MT.Month=MN.Month order by MT.Total_sales desc