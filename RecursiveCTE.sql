-- Problem 1: Employee hierarchy
DROP TABLE IF EXISTS cte1_Employees;
CREATE TABLE cte1_Employees(
    EmpId INT PRIMARY KEY,
    EmpName NVARCHAR(50),
    ManagerId INT NULL,
    Salary INT
);

INSERT INTO cte1_Employees (EmpId, EmpName, ManagerId, Salary) VALUES
(1, 'Aisha (CEO)', NULL, 250000),
(2, 'Ben', 1, 140000),
(3, 'Chloe', 1, 145000),
(4, 'Dev', 2, 110000),
(5, 'Evan', 2, 105000),
(6, 'Fiona', 3, 115000),
(7, 'Gabe', 3, 100000),
(8, 'Hana', 5, 90000),
(9, 'Ivan', 6, 88000);

WITH RecursiveEmployeeCTE AS (
	SELECT  EmpId, 1 AS Emplevel
	FROM cte1_Employees
	WHERE ManagerId IS NULL
	UNION ALL
	SELECT e.EmpId, R.Emplevel + 1
	FROM cte1_Employees e
	JOIN RecursiveEmployeeCTE R
	ON e.ManagerId = R.EmpId
)
SELECT * FROM RecursiveEmployeeCTE