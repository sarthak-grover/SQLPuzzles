;with upp_cte as (

SELECT * , DATEADD(DD , -1 * OrderID , OrderDate) Grouper FROM CustomerOrders
)

SELECT 
    CustomerID,
    MIN(OrderDate) AS StreakStart,
    MAX(OrderDate) AS StreakEnd,
    COUNT(*)       AS ConsecutiveDays,
    SUM(Amount)    AS StreakTotalAmount
FROM upp_cte
GROUP BY CustomerID, Grouper
ORDER BY CustomerID, StreakStart;
