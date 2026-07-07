use dhl_project1;
SELECT * FROM dhl_orders LIMIT 5;
SELECT * FROM dhl_routes LIMIT 5;

/*Check for Duplicate Order_ID*/
SELECT Order_ID,
       COUNT(*) AS Duplicate_Count
FROM dhl_orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

/*Check for Duplicate Shipment_ID*/
SELECT Shipment_ID,
       COUNT(*) AS Duplicate_Count
FROM dhl_shipments
GROUP BY Shipment_ID
HAVING COUNT(*) > 1;

/*Check NULL Delay_Hours*/
SELECT COUNT(*) AS Null_Delay
FROM dhl_shipments
WHERE Delay_Hours IS NULL;

DESCRIBE dhl_shipments;

SELECT Shipment_ID,
       Pickup_Date,
       Delivery_Date
FROM dhl_shipments
WHERE Delivery_Date < Pickup_Date;

SELECT *
FROM dhl_orders
WHERE Route_ID NOT IN (
    SELECT Route_ID
    FROM dhl_routes
);