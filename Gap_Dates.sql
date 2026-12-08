--Gaps in Date Ranges


CREATE TABLE EmployeeAttendance
(
EmployeeID INT,
AttendanceDate DATE
);


/*
EmployeeID	AttendanceDate
101	2026-01-01
101	2026-01-02
101	2026-01-05
101	2026-01-06
101	2026-01-10
102	2026-02-01
102	2026-02-04
102	2026-02-05
*/
INSERT INTO EmployeeAttendance VALUES
(101, '2026-01-01'),
(101, '2026-01-02'),
(101, '2026-01-05'),
(101, '2026-01-06'),
(101, '2026-01-10'),
(102, '2026-02-01'),
(102, '2026-02-04'),
(102, '2026-02-05');


SELECT * FROM EmployeeAttendance

;WITH NextAttendance AS (
    SELECT 
        EmployeeID,
        AttendanceDate,
        LEAD(AttendanceDate) OVER (
            PARTITION BY EmployeeID 
            ORDER BY AttendanceDate
        ) AS NextDate
    FROM EmployeeAttendance
)
SELECT 
    EmployeeID,
    DATEADD(DAY, 1, AttendanceDate) AS GapStartDate,
    DATEADD(DAY, -1, NextDate)      AS GapEndDate,
    DATEDIFF(DAY, AttendanceDate, NextDate) - 1 AS MissingDays
FROM NextAttendance
WHERE DATEDIFF(DAY, AttendanceDate, NextDate) > 1
ORDER BY EmployeeID, GapStartDate;



/*
EmployeeID	GapStartDate	GapEndDate	MissingDays
101	2026-01-03	2026-01-04	2
101	2026-01-07	2026-01-09	3
102	2026-02-02	2026-02-03	2
*/
