-- Assignment 3 - Question 4
-- Find the books that are currently issued and have crossed their
-- due date by more than 15 days.

SELECT b.Book_Id, b.Title, i.Member_Id, i.Due_Date,
       TRUNC(SYSDATE) - i.Due_Date AS Days_Overdue
FROM Issues i
JOIN Books b ON i.Book_Id = b.Book_Id
WHERE i.Return_Date IS NULL
  AND TRUNC(SYSDATE) - i.Due_Date > 15
ORDER BY i.Due_Date;
