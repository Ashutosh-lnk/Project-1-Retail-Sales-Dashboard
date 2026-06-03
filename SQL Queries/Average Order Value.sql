-- Average Order Value
create view [Avergae Order Value] as
with V as (select round(sum(Sales),0)S, count(distinct Order_ID)O from Orders)
select round((S/O)*100,2) Average_Order_Value from V