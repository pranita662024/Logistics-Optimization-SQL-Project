-- Delivery Agent Performance --


--  Rank agents (per route) by on-time delivery percentage
SELECT 
	Agent_ID,
	Route_ID,
	On_Time_Percentage,
	RANK() OVER(PARTITION BY Route_ID ORDER BY On_Time_Percentage DESC) AS Rank_agent
FROM DeliveryAgents
ORDER BY Route_ID, Rank_agent;

-- Agents with on time percentage less than 80%
SELECT *
FROM DeliveryAgents
WHERE On_Time_Percentage < 80



