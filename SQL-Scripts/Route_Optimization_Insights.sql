-- Route Optimization Insights --

/*
● For each route, calculate:
○ Average delivery time (in days).
○ Average traffic delay.
○ Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min.
*/
SELECT 
	r.Route_ID,
	ROUND(AVG(DATEDIFF(day,o.Expected_Delivery_Date,o.Actual_Delivery_Date)),2) AS Avg_Delivery_Time_in_days,
	ROUND(AVG(r.Traffic_Delay_Min),2) AS Average_Traffic_Delay,
	ROUND((r.Distance_KM/r.Average_Travel_Time_Min),2) AS Distance_Time_Efficiency_Ratio
FROM Orders o
JOIN Routes r
ON o.Route_ID = r.Route_ID 
GROUP BY r.Route_ID, r.Distance_KM, r.Average_Travel_Time_Min;

-- Top 3 routes with worst efficiency ratio
SELECT 
	TOP 3
	Route_ID,
	Start_Location,
	End_Location,
	ROUND((Distance_KM/Average_Travel_Time_Min),2) AS Distance_Time_Efficiency_Ratio
FROM Routes
ORDER BY ROUND((Distance_KM/Average_Travel_Time_Min),2);


-- Find routes with >20% delayed shipments.
SELECT 
	r.Route_ID, 
	r.Start_Location,
	r.End_Location,
	COUNT(*) AS Total_Shipments,
	SUM(CASE WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1 ELSE 0 END) AS Delayed_Shipments,
	ROUND(100 * SUM(CASE WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1 ELSE 0 END) / COUNT(*) , 2) AS Delay_Percentage
FROM Orders o
JOIN Routes r
ON o.Route_ID = r.Route_ID
GROUP BY r.route_ID, r.Start_Location, r.End_Location 
HAVING 100 * SUM(CASE WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1 ELSE 0 END) / COUNT(*) > 20
ORDER BY Delay_Percentage DESC;





