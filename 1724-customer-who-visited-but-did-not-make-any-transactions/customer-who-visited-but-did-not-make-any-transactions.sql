# Write your MySQL query statement below
Select v.customer_id, count(v.customer_id) as count_no_trans
From Visits as v
Left join Transactions as t
ON v.visit_id=t.visit_id
Where t.transaction_id IS NULL
Group by v.customer_id
