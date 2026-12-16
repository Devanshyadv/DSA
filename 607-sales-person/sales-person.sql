# Write your MySQL query statement below
With order_cte as(
    Select o.com_id, o.sales_id From
    Orders as o
    Join Company as c
    ON o.com_id=c.com_id
    where c.name  LIKE 'RED'
)
Select s.name From
SalesPerson as s
where s.sales_id Not IN (Select sales_id From Order_cte)
