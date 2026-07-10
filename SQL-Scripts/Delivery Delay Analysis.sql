-- Delivery Delay Analysis --
SELECT *
FROM DeliveryAgents


-- Delivery Delays (in days) for each order
SELECT 
	Order_ID, 
	DATEDIFF(day,Expected_Delivery_Date,Actual_Delivery_Date) AS "Delivery Delays"
FROM Orders  
ORDER BY Order_ID ASC;



-- Top 10 delayed routes based on average delay days.
WITH Cte_Delayed_Days AS 
(
	SELECT 
		Route_ID,
		DATEDIFF(day,Expected_Delivery_Date,Actual_Delivery_Date) AS Delivery_delays
	FROM Orders 
	WHERE Actual_Delivery_Date > Expected_Delivery_Date
)
SELECT 
	TOP 10 
	r.Route_ID,
	r.Start_Location,
	r.End_Location,
	AVG(CAST(c.Delivery_delays AS DECIMAL(10,2))) AS Average_Delay_Days
FROM Cte_Delayed_Days c
JOIN Routes r
ON c.Route_ID = r.Route_ID
GROUP BY r.Start_Location, r.End_Location, r.Route_ID
ORDER BY Average_Delay_Days DESC;




--  Using window functions to rank all orders by delay within each warehouse.
WITH Cte_Delayed_Days AS 
(
	SELECT 
		Warehouse_ID,
		Route_ID,
		DATEDIFF(day,Expected_Delivery_Date,Actual_Delivery_Date) AS Delivery_delays
	FROM Orders 
	WHERE Actual_Delivery_Date > Expected_Delivery_Date
)
SELECT 
	c.Route_ID,
	w.Warehouse_ID,
	w.Location,
	c.Delivery_delays,
	DENSE_RANK() OVER(PARTITION BY c.Warehouse_ID ORDER BY c.Delivery_delays DESC) AS Delivery_delays_rank
FROM Cte_Delayed_Days c
JOIN Warehouses w
ON c.Warehouse_ID = w.Warehouse_ID ;





















