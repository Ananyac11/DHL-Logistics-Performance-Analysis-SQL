use dhl_project1;

/*Calculate Delivery Delay*/
SELECT
    Shipment_ID,
    Pickup_Date,
    Delivery_Date,
    TIMESTAMPDIFF(HOUR, Pickup_Date, Delivery_Date) AS Delivery_Delay_Hours
FROM dhl_shipments;

/*Top 10 Delayed Routes*/
SELECT
    Route_ID,
    ROUND(AVG(Delay_Hours),2) AS Avg_Delay_Hours
FROM dhl_shipments
GROUP BY Route_ID
ORDER BY Avg_Delay_Hours DESC
LIMIT 10;

/*Rank Shipments Within Each Warehouse*/
SELECT
    Shipment_ID,
    Warehouse_ID,
    Delay_Hours,
    RANK() OVER (
        PARTITION BY Warehouse_ID
        ORDER BY Delay_Hours DESC
    ) AS Delay_Rank
FROM dhl_shipments;

/*Average Delay by Delivery Type*/
SELECT
    o.Delivery_Type,
    ROUND(AVG(s.Delay_Hours),2) AS Average_Delay
FROM dhl_orders o
JOIN shipments s
ON o.Order_ID = s.Order_ID
GROUP BY o.Delivery_Type;