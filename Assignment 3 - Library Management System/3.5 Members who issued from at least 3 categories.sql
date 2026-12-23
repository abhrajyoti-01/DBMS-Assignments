-- Assignment 3 - Question 5
-- Identify members who have issued books from at least three
-- different categories.

SELECT m.Member_Id, m.Member_Name,
       COUNT(DISTINCT b.Category_Id) AS Category_Count
FROM Members m
JOIN Issues i ON m.Member_Id = i.Member_Id
JOIN Books b ON i.Book_Id = b.Book_Id
GROUP BY m.Member_Id, m.Member_Name
HAVING COUNT(DISTINCT b.Category_Id) >= 3
ORDER BY m.Member_Id;
