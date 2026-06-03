-- Total Sales
create view TS as (
select round(sum(Sales),0) Total_Sales from Orders)
