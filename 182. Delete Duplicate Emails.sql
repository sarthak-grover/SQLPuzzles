Write a SQL query to delete all duplicate email entries in a table named Person,
keeping only unique emails based on its smallest Id.
+----+------------------+
| Id | Email |
+----+------------------+
| 1 | john@example.com |
| 2 | bob@example.com |
| 3 | john@example.com |
+----+------------------+
Id is the primary key column for this table.
For example, after running your query, the above Person table should have the
following rows:
+----+------------------+
| Id | Email |
+----+------------------+
| 1 | john@example.com |
| 2 | bob@example.com |
+----+------------------+
Note:
Your output is the whole Person table after executing your sql. Use delete
statement.




DROP TABLE IF EXISTS temp_puzz_182_Person

CREATE TABLE temp_puzz_182_Person (
    Id INT ,
    Email VARCHAR(255)
);

INSERT INTO temp_puzz_182_Person (Id, Email) VALUES
(1, 'john@example.com'),
(2, 'bob@example.com'),
(3, 'john@example.com');

WITH UPP_CTE AS (
SELECT *, ROW_NUMBER() OVER (PARTITION BY EMAIL ORDER BY (SELECT ID)) AS RK FROM temp_puzz_182_Person

)

DELETE FROM UPP_CTE WHERE RK > 1


  
