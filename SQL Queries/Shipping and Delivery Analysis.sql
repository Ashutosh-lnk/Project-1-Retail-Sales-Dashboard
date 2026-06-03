--shipping and delivery analysis wrt orders
create view SDA as 
--with SDA as 
(select distinct o.Order_ID,DATEDIFF(dd,o.Order_Date,o.Ship_Date) time_taken,
dense_rank() over(order by DATEDIFF(dd,o.Order_Date,o.Ship_Date) desc) Ranking_WRT_SD_diff
from orders o)
--select * from SDA where Ranking_WRT_SD_diff=1


--join Customers c on o.Customer_ID=c.Customer_ID
--,o.Order_Date,o.Ship_Date,o.Ship_Mode,c.Region