-- Assignment 3 - Setup
-- Calculate the fine for books returned late (Rs. 5 per day) and
-- update the number of available copies of each book.

UPDATE Issues
SET Fine_Amount = (Return_Date - Due_Date) * 5
WHERE Return_Date > Due_Date;

UPDATE Books b
SET Available_Copies = Total_Copies - (SELECT COUNT(*)
                                       FROM Issues i
                                       WHERE i.Book_Id = b.Book_Id
                                         AND i.Return_Date IS NULL);

COMMIT;
