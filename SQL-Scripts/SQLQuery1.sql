
-- Calculate Delivery Delays (in days) for each order 
SELECT 
	Order_ID, 
	DATEDIFF(day,Expected_Delivery_Date,Actual_Delivery_Date) AS "Delivery Delays"
FROM Orders  
ORDER BY Order_ID ASC;














