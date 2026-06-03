-- Total Orders
create view [Total Orders] as
select count(distinct Order_ID) Total_Orders from Orders