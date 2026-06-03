-- top customers
create view TCs as 
with TC as 
(select Customer_ID,round(sum(sales),0) Total_sales from Orders group by Customer_ID )
select distinct top 5 TC.*,C.Customer_Name from TC join Customers C on TC.Customer_ID=C.Customer_ID order by Total_sales desc

