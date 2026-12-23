-- Assignment 3 - Question 7
-- Find members who have issued all books available in a particular
-- category. Change 'Database' to check another category.

SELECT m.Member_Id, m.Member_Name
FROM Members m
JOIN Issues i ON m.Member_Id = i.Member_Id
JOIN Books b ON i.Book_Id = b.Book_Id
JOIN Categories c ON b.Category_Id = c.Category_Id
WHERE c.Category_Name = 'Database'
GROUP BY m.Member_Id, m.Member_Name
HAVING COUNT(DISTINCT b.Book_Id) = (SELECT COUNT(*)
                                    FROM Books b2
                                    JOIN Categories c2 ON b2.Category_Id = c2.Category_Id
                                    WHERE c2.Category_Name = 'Database')
ORDER BY m.Member_Id;
