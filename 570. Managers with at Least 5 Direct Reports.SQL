The Employee table holds all employees including their managers. Every employee
has an Id, and there is also a column for the manager Id.
+------+----------+-----------+----------+
|Id |Name |Department |ManagerId |
+------+----------+-----------+----------+
|101 |John |A |null |
|102 |Dan |A |101 |
|103 |James |A |101 |
|104 |Amy |A |101 |
|105 |Anne |A |101 |
|106 |Ron |B |101 |
Solution
01/21/2020 (MySQL):
577. Employee Bonus
Description
+------+----------+-----------+----------+
Given the Employee table, write a SQL query that finds out managers with at
least 5 direct report. For the above table, your SQL query should return:
+-------+
| Name |
+-------+
| John |
+-------+
Note:
No one would report to himself.











DROP TABLE IF EXISTS temp_570_Manager

CREATE TABLE temp_570_Manager (
    Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    ManagerId INT
);


INSERT INTO temp_570_Manager (Id, Name, Department, ManagerId) VALUES
(101, 'John', 'A', NULL),
(102, 'Dan', 'A', 101),
(103, 'James', 'A', 101),
(104, 'Amy', 'A', 101),
(105, 'Anne', 'A', 101),
(106, 'Ron', 'B', 101);

;WITH UPP_CTE AS (
SELECT ManagerId , COUNT(*) AS Count FROM temp_570_Manager 
GROUP BY ManagerId
HAVING COUNT(*) >= 5
)

SELECT temp_570_Manager.Name FROM UPP_CTE
JOIN temp_570_Manager ON UPP_CTE.ManagerId = Id
