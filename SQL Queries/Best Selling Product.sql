-- Best selling Product
--PTS as Product Total Sales
create view BSP as 
with PTS as 
(select Product_ID, sum(Sales) as total_sales from Orders group by Product_ID)
select distinct top 1 dense_rank() over (order by total_sales desc) top_products,PTS.*,P.Product_Name from PTS 
join Products P on PTS.Product_ID=P.Product_ID order by total_sales desc
