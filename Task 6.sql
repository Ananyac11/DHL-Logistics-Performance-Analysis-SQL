/*Shipment Status Distribution*/
SELECT
    Delivery_Status,
    COUNT(*) AS Total_Shipments
FROM dhl_shipments
GROUP BY Delivery_Status
ORDER BY Total_Shipments DESC;

/*Delayed Shipments by Current Status*/
SELECT
    Delivery_Status,
    COUNT(*) AS Delayed_Shipments
FROM dhl_shipments
WHERE Delay_Hours > 0
GROUP BY Delivery_Status
ORDER BY Delayed_Shipments DESC;

/*Average Delay by Shipment Status*/
SELECT
    Delivery_Status,
    ROUND(AVG(Delay_Hours),2) AS Average_Delay_Hours
FROM dhl_shipments
GROUP BY Delivery_Status
ORDER BY Average_Delay_Hours DESC;

/*Shipment Status Percentage*/
SELECT
    Delivery_Status,
    COUNT(*) AS Total_Shipments,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dhl_shipments),
        2
    ) AS Status_Percentage
FROM dhl_shipments
GROUP BY Delivery_Status
ORDER BY Status_Percentage DESC;