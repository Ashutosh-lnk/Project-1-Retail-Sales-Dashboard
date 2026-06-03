-- Total Customers
create view [Total Customers] as 
select count(distinct Customer_ID) Total_Customers from Customers 