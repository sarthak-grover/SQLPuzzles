--Maximum Consecutive Login Days


CREATE TABLE Numbers (ID INT);

INSERT INTO Numbers VALUES
(1), (2), (3), (6), (7), (10), (12), (13);


;WITH UPP_CTE AS (
SELECT *, ROW_NUMBER() OVER (ORDER BY ID) AS RK FROM Numbers 
)
,Grouper_CTE AS
(SELECT *, ID - RK AS Grouper FROM UPP_CTE
)

SELECT MIN(ID) , MAX(ID) FROM Grouper_CTE
GROUP BY Grouper

/*
(No column name)	(No column name)
1	3
6	7
10	10
12	13
*/
