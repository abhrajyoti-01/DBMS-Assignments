-- Assignment 3 - Question 3
-- Calculate the total fine collected for each month in a given year
-- and display the result in chronological order.
-- The fine is collected on the return date. Change 2026 for another year.

SELECT TO_CHAR(Return_Date, 'YYYY-MM') AS Fine_Month,
       SUM(Fine_Amount) AS Total_Fine
FROM Issues
WHERE EXTRACT(YEAR FROM Return_Date) = 2026
  AND Fine_Amount > 0
GROUP BY TO_CHAR(Return_Date, 'YYYY-MM')
ORDER BY Fine_Month;
