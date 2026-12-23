-- Assignment 3 - Question 8
-- Calculate the average number of days books are kept before return,
-- category-wise.

SELECT c.Category_Name,
       ROUND(AVG(i.Return_Date - i.Issue_Date), 2) AS Avg_Days_Kept
FROM Categories c
JOIN Books b ON c.Category_Id = b.Category_Id
JOIN Issues i ON b.Book_Id = i.Book_Id
WHERE i.Return_Date IS NOT NULL
GROUP BY c.Category_Name
ORDER BY c.Category_Name;
