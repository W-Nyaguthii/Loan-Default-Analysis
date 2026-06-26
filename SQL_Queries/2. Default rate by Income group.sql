SELECT 
CASE 
	WHEN Income < 30000 THEN 'Under 30K'
	WHEN Income BETWEEN 30000 AND 60000 THEN '30-60K'
    WHEN Income BETWEEN 60000 AND 100000 THEN '60-100K'
	ELSE 'Above 100K'
END AS Income_Group,
COUNT(*) AS Total_Borrowers,
SUM(`Default`) AS Total_Defaults,
ROUND(SUM(`Default`) * 100.0 / COUNT(*), 2) AS Default_rate_pct
FROM loan_default
GROUP BY Income_Group
ORDER BY Default_rate_pct DESC; 

-- 1. Created the Income_Group based on income
-- 2. Got Total_Borrowers per Income_Group
-- 3. Got Sum of Defaults per Income_Group
-- 4. Calculated Default Rate Percentage by Sum of defaults/Total Borrowers * 100 then rounded off to 2 d.p
