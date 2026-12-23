-- Assignment 3 - Question 10
-- Display the member details and total fine amount for members whose
-- total fine exceeds the average fine of all members.
-- Average fine = total of all fines / total number of members.

SELECT m.Member_Id, m.Member_Name, m.Member_Type, m.Phone,
       SUM(i.Fine_Amount) AS Total_Fine
FROM Members m
JOIN Issues i ON m.Member_Id = i.Member_Id
GROUP BY m.Member_Id, m.Member_Name, m.Member_Type, m.Phone
HAVING SUM(i.Fine_Amount) > (SELECT SUM(Fine_Amount) FROM Issues)
                            / (SELECT COUNT(*) FROM Members)
ORDER BY Total_Fine DESC;
