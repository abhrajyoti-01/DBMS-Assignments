-- Assignment 3 - Question 9
-- Detect books that have been reissued by the same member more than once.
-- This lists every book the same member has issued more than one time.
-- To list only books reissued two or more times, use COUNT(*) > 2.

SELECT b.Book_Id, b.Title, m.Member_Id, m.Member_Name,
       COUNT(*) AS Times_Issued
FROM Issues i
JOIN Books b ON i.Book_Id = b.Book_Id
JOIN Members m ON i.Member_Id = m.Member_Id
GROUP BY b.Book_Id, b.Title, m.Member_Id, m.Member_Name
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;
