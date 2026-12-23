-- Assignment 3 - Question 6
-- Display the names of authors whose books have never been issued
-- by any member.

SELECT DISTINCT a.Author_Name
FROM Authors a
JOIN Books b ON a.Author_Id = b.Author_Id
WHERE NOT EXISTS (SELECT 1
                  FROM Books b2
                  JOIN Issues i ON b2.Book_Id = i.Book_Id
                  WHERE b2.Author_Id = a.Author_Id);
