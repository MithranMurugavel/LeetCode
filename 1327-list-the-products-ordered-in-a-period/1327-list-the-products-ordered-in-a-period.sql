# Write your MySQL query statement below

select p.product_name, SUM(od.unit) as unit from Products p right join Orders od ON od.product_id = p.product_id where od.order_date between '2020-02-01' and '2020-02-29' group by od.product_id 
having SUM(od.unit) > 99;