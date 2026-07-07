/*Rank Delivery Agents (Per Route)*/
SELECT
    s.Route_ID,
    s.Agent_ID,
    ROUND(
        (SUM(CASE WHEN s.Delay_Hours = 0 THEN 1 ELSE 0 END)
        * 100.0) / COUNT(*),
        2
    ) AS On_Time_Percentage,
    RANK() OVER (
        PARTITION BY s.Route_ID
        ORDER BY
        (SUM(CASE WHEN s.Delay_Hours = 0 THEN 1 ELSE 0 END)
        * 100.0) / COUNT(*) DESC
    ) AS Agent_Rank
FROM dhl_shipments s
GROUP BY s.Route_ID, s.Agent_ID;

/*Agents with On-Time % Below 85% */
SELECT
    Agent_ID,
    ROUND(
        (SUM(CASE WHEN Delay_Hours = 0 THEN 1 ELSE 0 END)
        * 100.0) / COUNT(*),
        2
    ) AS On_Time_Percentage
FROM dhl_shipments
GROUP BY Agent_ID
HAVING On_Time_Percentage < 85
ORDER BY On_Time_Percentage;

/*Compare Top 5 vs Bottom 5 Agents*/
SELECT
    'Top 5' AS Agent_Group,
    ROUND(AVG(Avg_Rating),2) AS Average_Rating,
    ROUND(AVG(Experience_Years),2) AS Average_Experience
FROM (
    SELECT
        da.Agent_ID,
        da.Avg_Rating,
        da.Experience_Years,
        (SUM(CASE WHEN s.Delay_Hours = 0 THEN 1 ELSE 0 END)
        * 100.0
        / COUNT(*)) AS On_Time_Percentage
    FROM dhl_delivery_agents da
    JOIN dhl_shipments s
        ON da.Agent_ID = s.Agent_ID
    GROUP BY da.Agent_ID, da.Avg_Rating,
    da.Experience_Years
    ORDER BY On_Time_Percentage DESC
    LIMIT 5
) AS TopAgents

UNION ALL

SELECT
    'Bottom 5' AS Agent_Group,
    ROUND(AVG(Avg_Rating),2),
    ROUND(AVG(Experience_Years),2)
FROM (
    SELECT
        da.Agent_ID,
        da.Avg_Rating,
        da.Experience_Years,
        (SUM(CASE WHEN s.Delay_Hours = 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*)) AS On_Time_Percentage
    FROM dhl_delivery_agents da
    JOIN dhl_shipments s
        ON da.Agent_ID = s.Agent_ID
    GROUP BY da.Agent_ID, da.Avg_Rating, da.Experience_Years
    ORDER BY On_Time_Percentage ASC
    LIMIT 5
) AS BottomAgents;