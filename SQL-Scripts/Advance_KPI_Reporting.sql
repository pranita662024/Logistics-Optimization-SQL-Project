-- Advance KPI Reporting

-- Average Delivery Delay per region 

SELECT r.Start_Location, ROUND(AVG(DATEDIFF(day,o.Expected_Delivery_Date,o.Actual_Delivery_Date)),2) AS Average_delay_days
FROM Orders o
JOIN Routes r
ON o.Route_ID = r.Route_ID
WHERE o.Delivery_Status =  'Delayed'
GROUP BY r.Start_Location
ORDER BY Average_delay_days DESC;

-- Percentage of On-Time Delivery 
SELECT 
	ROUND( 100 * SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0 END) / COUNT(*),2) AS Percent_On_Time_Delivery
FROM Orders;

-- Average Traffic Delay per route 
SELECT Route_ID, AVG(Traffic_Delay_Min) AS Avg_Traffic_Delay_Per_Route
FROM Routes 
GROUP BY Route_ID
ORDER BY Avg_Traffic_Delay_Per_Route DESC;

