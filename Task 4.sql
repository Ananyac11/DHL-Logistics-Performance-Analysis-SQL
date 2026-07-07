/*Top 3 Warehouses with Highest Average Delay*/
SELECT
    Warehouse_ID,
    ROUND(AVG(Delay_Hours),2) AS Avg_Delay
FROM dhl_shipments
GROUP BY Warehouse_ID
ORDER BY Avg_Delay DESC
LIMIT 3;

/*Total Shipments vs Delayed Shipments*/
SELECT
    Warehouse_ID,
    COUNT(*) AS Total_Shipments,
    SUM(CASE
            WHEN Delay_Hours > 0 THEN 1
            ELSE 0
        END) AS Delayed_Shipments
FROM dhl_shipments
GROUP BY Warehouse_ID
ORDER BY Total_Shipments DESC;

/*Warehouses Above Global Average Delay*/
WITH WarehouseDelay AS (
    SELECT
        Warehouse_ID,
        AVG(Delay_Hours) AS Avg_Delay
    FROM dhl_shipments
    GROUP BY Warehouse_ID
),
GlobalDelay AS (
    SELECT AVG(Delay_Hours) AS Global_Avg
    FROM dhl_shipments
)
SELECT
    wd.Warehouse_ID,
    ROUND(wd.Avg_Delay,2) AS Avg_Delay
FROM WarehouseDelay wd
JOIN GlobalDelay gd
ON wd.Avg_Delay > gd.Global_Avg;

/*Rank Warehouses by On-Time Delivery Percentage*/
SELECT
    Warehouse_ID,
    ROUND(
        (SUM(CASE
                WHEN Delay_Hours = 0 THEN 1
                ELSE 0
            END) * 100.0) / COUNT(*),
        2
    ) AS On_Time_Percentage,
    RANK() OVER (
        ORDER BY
            (SUM(CASE
                    WHEN Delay_Hours = 0 THEN 1
                    ELSE 0
                END) * 100.0) / COUNT(*) DESC
    ) AS Warehouse_Rank
FROM dhl_shipments
GROUP BY Warehouse_ID;