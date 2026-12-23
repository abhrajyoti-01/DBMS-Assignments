-- Assignment 2 - Question 3(c)
-- Find the Number of wickets of that player whose Birth place
-- in Mattumagala.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, NVL(SUM(b.Nwickets), 0) AS Total_Wickets
FROM Player p
LEFT JOIN Bowling b ON p.Player_Id = b.Player_Id
WHERE p.Bplace = 'Mattumagala'
GROUP BY p.Player_Id, p.Fname, p.Lname;
