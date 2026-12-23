-- Assignment 2 - Question 2(a)
-- Find the total run scored by a player who played First Test in 1991.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, SUM(b.Nrun_sc) AS Total_Runs
FROM Player p
JOIN Batting b ON p.Player_Id = b.Player_Id
WHERE p.Ftest = 1991
GROUP BY p.Player_Id, p.Fname, p.Lname;
