SELECT
  CASE WHEN Income < 30000 THEN 'Low Income'
     ELSE 'Higher Income' END AS Income_Group,
  CASE WHEN LoanAmount > 50000 THEN 'High Loan' 
      ELSE 'Low Loan' END AS Loan_Size,
  COUNT(*) AS total,
  ROUND(SUM(`Default`) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM loan_default
GROUP BY Income_Group, Loan_Size
ORDER BY default_rate_pct DESC;
