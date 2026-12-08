--4. Maximum Consecutive Login Days

CREATE TABLE UserLogins
(
    UserID INT,
    LoginDate DATE
);

INSERT INTO UserLogins VALUES
(1, '2026-01-01'),
(1, '2026-01-02'),
(1, '2026-01-03'),
(1, '2026-01-05'),
(1, '2026-01-06'),
(1, '2026-01-10'),
(2, '2026-01-01'),
(2, '2026-01-02'),
(2, '2026-01-04'),
(2, '2026-01-05'),
(2, '2026-01-06');

WITH DistinctLogins AS (
    -- Deduplicate in case a user logged in multiple times on the same day
    SELECT DISTINCT UserID, LoginDate
    FROM UserLogins
),
StreakGroups AS (
    SELECT 
        UserID,
        LoginDate,
        ROW_NUMBER() OVER (PARTITION BY UserID ORDER BY LoginDate) rk,
        DATEADD(
            DAY, 
            -ROW_NUMBER() OVER (PARTITION BY UserID ORDER BY LoginDate), 
            LoginDate
        ) AS grp
    FROM DistinctLogins
)

--SELECT * FROM StreakGroups

SELECT 
    UserID,
    MIN(LoginDate) AS StreakStart,
    MAX(LoginDate) AS StreakEnd,
    COUNT(*)       AS ConsecutiveDays
FROM StreakGroups
GROUP BY UserID, grp
ORDER BY UserID, StreakStart;
