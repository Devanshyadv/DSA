# Write your MySQL query statement below
/*With cte as(
    select * ,count(customer_number) as counts
    From Orders
    Group by customer_number
    Order by counts Desc
    limit 1
)
SELECT customer_number
From cte */
select customer_number FROM Orders
group by customer_number
order by COUNT(*) DESC
LIMIT 1;


