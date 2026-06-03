-- Regional Performance
create view [Regional Performance] as
select Region,round(sum(sales),0)Total_sales,round(sum(profit),0)Total_profit from Customers c join Orders o on c.Customer_ID=o.Customer_ID group by c.Region