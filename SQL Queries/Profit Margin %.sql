-- Profit Margin %
create view [Profit Margin] as
with TV as 
(select round(sum(Profit),0)P,round(sum(Sales),0)S from Orders)
select round((P/S)*100,2) Profit_Margin from TV