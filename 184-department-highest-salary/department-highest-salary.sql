# Write your MySQL query statement below
with cte as(
    Select * ,Dense_rank() Over(partition by departmentId  Order BY salary DESC) as salary_rank
From Employee
)
SElect d.name as Department,c.name as Employee ,c.salary as Salary
From cte as c
Join Department as d
ON c.departmentId=d.id
Where c.salary_rank=1