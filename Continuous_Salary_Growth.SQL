--7. Find Employees With Continuous Salary Growth 
CREATE TABLE EmployeeSalary
(
    EmployeeID INT,
    SalaryMonth DATE,
    Salary INT
);

INSERT INTO EmployeeSalary VALUES
(101, '2026-01-01', 50000),
(101, '2026-02-01', 55000),
(101, '2026-03-01', 60000),
(101, '2026-04-01', 58000),
(101, '2026-05-01', 65000),
(102, '2026-01-01', 40000),
(102, '2026-02-01', 45000),
(102, '2026-03-01', 50000),
(103, '2026-01-01', 60000),
(103, '2026-02-01', 55000);




WITH SalaryCheck AS (
    SELECT 
        EmployeeID,
        Salary,
        LAG(Salary) OVER (PARTITION BY EmployeeID ORDER BY SalaryMonth) AS PrevSalary
    FROM EmployeeSalary
)
SELECT EmployeeID
FROM SalaryCheck
GROUP BY EmployeeID
HAVING COUNT(*) > 1 -- Ensures at least 2 months of data exist
   AND SUM(CASE WHEN PrevSalary IS NOT NULL AND Salary <= PrevSalary THEN 1 ELSE 0 END) = 0;
