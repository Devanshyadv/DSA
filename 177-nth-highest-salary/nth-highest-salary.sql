CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
      # Write your MySQL query statement below.
      WITH CTE AS(
        SELECT 
        DISTINCT salary,
        DENSE_RANK()OVER(ORDER BY salary DESC) AS rank_col
        FROM Employee
      )
      SELECT salary
      FROM CTE
      WHERE rank_col=N
      LIMIT 1

  );
END