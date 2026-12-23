-- Assignment 3 - Question 1
-- Find the top 5 books that have been issued the maximum number of
-- times, along with their issue count.

SELECT *
FROM (SELECT b.Book_Id, b.Title, COUNT(*) AS Issue_Count
      FROM Books b
      JOIN Issues i ON b.Book_Id = i.Book_Id
      GROUP BY b.Book_Id, b.Title
      ORDER BY COUNT(*) DESC, b.Title)
WHERE ROWNUM <= 5;
