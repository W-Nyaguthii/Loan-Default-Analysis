SELECT 
CASE 
	WHEN LoanAmount < 50000 THEN 'Under 50K'
	WHEN LoanAmount BETWEEN 50000 AND 100000 THEN '50-100K'
    WHEN LoanAmount BETWEEN 100000 AND 200000 THEN '100-200K'
	ELSE 'Above 200K'
END AS Loan_Range,
COUNT(*) AS Total,
SUM(`Default`) AS Total_Defaults,
ROUND(SUM(`Default`) * 100.0 / COUNT(*), 2) AS Default_rate_pct
FROM loan_default
GROUP BY Loan_Range
ORDER BY Default_rate_pct DESC; 


-- 1. Created the Loan_range based on loan amount
-- 2. Got Total count of loans per Loan_Range
-- 3. Got Sum of Defaults per Loan_Range
-- 4. Calculated Default Rate Percentage by Sum of defaults/Total  * 100 then rounded off to 2 d.p
 