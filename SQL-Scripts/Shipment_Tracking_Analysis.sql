-- Shipment Tracking Analytics -- 

-- List the last checkpoint and time for each order
WITH CTE_Last_Checkpoint_Time AS 
(
SELECT 
    Order_ID,
	Checkpoint1 AS Last_Checkpoint,
	Checkpoint_Time AS Last_Checkpoint_Time,
	ROW_NUMBER() OVER(PARTITION BY Order_ID ORDER BY Checkpoint_Time DESC) AS rnk
FROM [Shipment Tracking Table ]
)
SELECT Order_ID, Last_Checkpoint, Last_Checkpoint_Time
FROM CTE_Last_Checkpoint_Time
WHERE rnk = 1;

SELECT *
FROM [Shipment Tracking Table ];

-- Most common delay reasons excluding none 
WITH CTE_Most_Common_Delay_Reason AS
(
SELECT COUNT(*) AS Count_of_Delay_Reason ,Delay_Reason 
FROM [Shipment Tracking Table ]
WHERE Delay_Reason != 'None'
GROUP BY Delay_Reason
)
SELECT Top 2 Delay_Reason, Count_of_Delay_Reason
FROM CTE_Most_Common_Delay_Reason 
ORDER BY Count_of_Delay_Reason DESC;

-- Checkpoints with >2 delayed_checkpoints 
SELECT Order_ID, COUNT(*) AS Delayed_Checkpoints
FROM [Shipment Tracking Table ]
WHERE Delay_Reason <> 'None'
GROUP BY Order_ID
HAVING COUNT(Checkpoint1) > 2


