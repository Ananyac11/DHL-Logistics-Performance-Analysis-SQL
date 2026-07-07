/*Average Transit Time per Route*/
SELECT
    Route_ID,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, Pickup_Date, Delivery_Date)),2) AS Avg_Transit_Time_Hours
FROM dhl_shipments
GROUP BY Route_ID
ORDER BY Avg_Transit_Time_Hours DESC;

/*Average Delay per Route*/
SELECT
    Route_ID,
    ROUND(AVG(Delay_Hours),2) AS Avg_Delay_Hours
FROM dhl_shipments
GROUP BY Route_ID
ORDER BY Avg_Delay_Hours DESC;

/*Distance-to-Time Efficiency Ratio*/
SELECT
    r.Route_ID,
    r.Distance_KM,
    r.Avg_Transit_Time_Hours,
    ROUND(r.Distance_KM / r.Avg_Transit_Time_Hours,2) AS Efficiency_Ratio
FROM dhl_routes r
ORDER BY Efficiency_Ratio DESC;

/*Worst 3 Routes*/
SELECT
    Route_ID,
    Distance_KM,
    Avg_Transit_Time_Hours,
    ROUND(Distance_KM / Avg_Transit_Time_Hours,2) AS Efficiency_Ratio
FROM dhl_routes
ORDER BY Efficiency_Ratio ASC
LIMIT 3;

/*Routes with More Than 20% Delayed Shipments*/
SELECT
    Route_ID,
    COUNT(*) AS Total_Shipments,
    SUM(CASE WHEN Delay_Hours > 0 THEN 1 ELSE 0 END) AS Delayed_Shipments,
    ROUND(
        (SUM(CASE WHEN Delay_Hours > 0 THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS Delay_Percentage
FROM dhl_shipments
GROUP BY Route_ID
HAVING Delay_Percentage > 20;