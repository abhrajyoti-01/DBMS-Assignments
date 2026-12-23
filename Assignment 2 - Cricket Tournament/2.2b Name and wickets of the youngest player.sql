-- Assignment 2 - Question 2(b)
-- Find the name and the number of wickets taken by the youngest
-- player in the data base.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, NVL(SUM(b.Nwickets), 0) AS Total_Wickets
FROM Player p
LEFT JOIN Bowling b ON p.Player_Id = b.Player_Id
WHERE p.Yborn = (SELECT MAX(Yborn) FROM Player)
GROUP BY p.Player_Id, p.Fname, p.Lname;
