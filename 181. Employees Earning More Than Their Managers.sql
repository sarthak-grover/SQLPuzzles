
drop table if exists temp_puzz_180_Employees


CREATE TABLE temp_puzz_180_Employees (
    Id INT,
    Name VARCHAR(50),
    Salary INT,
    ManagerId INT
);

-- Step 2: Insert sample data
INSERT INTO temp_puzz_180_Employees (Id, Name, Salary, ManagerId) VALUES
(1, 'Joe', 70000, 3),
(2, 'Henry', 80000, 4),
(3, 'Sam', 60000, NULL),
(4, 'Max', 90000, NULL);


SELECT *, MGR.SALARY FROM temp_puzz_180_Employees EMP
JOIN temp_puzz_180_Employees MGR ON EMP.MANAGERID = MGR.ID

WHERE EMP.SALARY > MGR.SALARY
