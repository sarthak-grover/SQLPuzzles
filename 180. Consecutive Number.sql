Write a SQL query to find all numbers that appear at least three times
consecutively.
+----+-----+
| Id | Num |
+----+-----+
| 1 | 1 |
| 2 | 1 |
| 3 | 1 |
| 4 | 2 |
| 5 | 1 |


For example, given the above Logs table, 1 is the only number that appears
consecutively for at least three times.
+-----------------+
| ConsecutiveNums |
+-----------------+
| 1 |
+-----------------+




-- Step 1: Create the Logs table
DROP TABLE IF EXISTS temp_puzz_180_Consecutive
CREATE TABLE temp_puzz_180_Consecutive (
    Id INT,
    Num INT
);

-- Step 2: Insert sample data
INSERT INTO temp_puzz_180_Consecutive (Id, Num) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 1),
(6, 2),
(7, 2);


--Solution 1 
SELECT DISTINCT one.Num FROM temp_puzz_180_Consecutive one
JOIN temp_puzz_180_Consecutive two ON one.Id = two.id - 1
JOIN temp_puzz_180_Consecutive three ON one.Id = three.id - 2
WHERE one.Num = two.Num and one.Num = three.Num




--Solution 2
;WITH UPP_CTE AS (
SELECT *,
LAG(Num , 1) OVER (ORDER BY ID) AS Prev1,
LAG(Num , 2) OVER (ORDER BY ID) AS Prev2
FROM temp_puzz_180_Consecutive 
)

SELECT DISTINCT Num FROM UPP_CTE
WHERE num = prev1 and num = prev2
