-- Assignment 3 - Question 2
-- Display the details of library members who have never returned a
-- book late, even once, since their registration.
-- A member still holding an overdue book is also treated as late.
-- A member who has not borrowed any book is included.

SELECT m.*
FROM Members m
WHERE NOT EXISTS (SELECT 1
                  FROM Issues i
                  WHERE i.Member_Id = m.Member_Id
                    AND NVL(i.Return_Date, TRUNC(SYSDATE)) > i.Due_Date)
ORDER BY m.Member_Id;
