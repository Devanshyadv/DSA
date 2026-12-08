# Write your MySQL query statement below
SELECT p.firstName as firstName,p.lastName as lastName,a.city as city,a.state as state
From Person as p
Left Join Address as a
ON p.personId=a.personId;