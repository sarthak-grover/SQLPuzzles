
DROP TABLE IF EXISTS temp_196_Weather

CREATE TABLE temp_196_Weather (
    Id INT PRIMARY KEY,
    RecordDate DATE,
    Temperature INT
);


INSERT INTO temp_196_Weather (Id, RecordDate, Temperature) VALUES
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);




-- Query to Find Days with Higher Temperature than Previous Day

SELECT * FROM temp_196_Weather tod 
JOIN temp_196_Weather yes
ON DATEDIFF(DD,yes.RecordDate, tod.RecordDate  ) = 1
WHERE TOD.Temperature > YES.Temperature

