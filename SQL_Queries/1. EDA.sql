SELECT * FROM loan_default;

-- To check number of rows 
SELECT COUNT(*)
FROM loan_default;     -- =206,587 rows
-- Used 206,587 rows of data out of the 255,347 rows that are present in the raw dataset
-- This is due to the processing power of the computer i'm currently using

-- How many defaults vs non-defaults?
SELECT `Default`, COUNT(*) AS count
FROM loan_default
GROUP BY `Default`;      
   -- 24,0009 are Defaulters & 182,578 are non-defaulters
   
-- check for null values
SELECT COUNT(*)
FROM loan_default
WHERE LoanID = null;