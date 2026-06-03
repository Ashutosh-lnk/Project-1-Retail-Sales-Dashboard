-- discount impact analysis
--high discount, high sales
create view DIA as
with HDHS as
(select distinct top 5 p.Product_Name,o.Sales,o.Discount,'HDHS' as Analysis from orders o join Products p 
on o.Product_ID=p.Product_ID 
order by o.Discount desc,o.Sales desc),
--low discount, low sales
LDLS as
(select distinct top 5 p.Product_Name,o.Sales,o.Discount,'LDLS' as Analysis from orders o join Products p 
on o.Product_ID=p.Product_ID 
order by o.Discount,o.Sales),
--low discount, high sales
LDHS as
(select distinct top 5 p.Product_Name,o.Sales,o.Discount,'LDHS' as Analysis from orders o join Products p 
on o.Product_ID=p.Product_ID 
order by o.Discount,o.Sales desc),
--high discount, low sales
HDLS as
(select distinct top 5 p.Product_Name,o.Sales,o.Discount,'HDLS' as Analysis from orders o join Products p 
on o.Product_ID=p.Product_ID 
order by o.Discount desc,o.Sales)
select * from HDHS union all 
select * from HDLS union all
select * from LDHS union all
select * from LDLS