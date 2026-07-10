-- Warehouse Performance --

 -- Top 3 warehouses with the highest average processing time
 SELECT 
	TOP 3
	Warehouse_ID,
	Location,
	AVG(Processing_Time_Min) AS Average_Processing_Time 
FROM [Warehouses ]
GROUP BY Warehouse_ID, Location
ORDER BY Average_Processing_Time DESC;


-- Calculation of total shipments vs delayed shipments for each warehouse 
SELECT 
	w.Warehouse_ID,
	w.Location,
	COUNT(*) AS Total_Shipments,
	SUM(CASE WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1 ELSE 0 END) AS Delayed_Shipments
FROM Orders o 
JOIN Warehouses w 
ON o.Warehouse_ID = w.Warehouse_ID 
GROUP BY w.Warehouse_ID, w.Location
ORDER BY Delayed_Shipments DESC;

-- Bottleneck Warehouses whose Processing Time is greater then the global average processing time
WITH CTE_Processing_time AS 
(
SELECT 
	AVG(CAST(Processing_Time_Min AS DECIMAL(10,2))) AS Global_Average_Processing_Time
	FROM Warehouses 
)
SELECT 
	w.Warehouse_ID,
	w.Location,
	w.Processing_Time_Min,
	c.Global_Average_Processing_Time
FROM Warehouses w
CROSS JOIN CTE_Processing_time c 
WHERE w.Processing_Time_Min > c.Global_Average_Processing_Time 
ORDER BY w.Processing_Time_Min DESC ;


-- Rank Warehouses based on 'On-Time' Delivery Percentage
SELECT *, RANK() OVER(ORDER BY On_time_Delivery_Percent DESC) AS Ranks_of_On_Time_Delivery_Warehouses
FROM (
SELECT 
	w.Warehouse_ID,
	w.Location,
	CAST(100.0 * SUM(CASE WHEN o.Actual_Delivery_Date <= o.Expected_Delivery_Date THEN 1 ELSE 0 END ) / COUNT(*) AS decimal(10,2)) AS On_time_Delivery_Percent
FROM Orders o
JOIN Warehouses w 
ON o.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_ID, w.Location
) t

 












