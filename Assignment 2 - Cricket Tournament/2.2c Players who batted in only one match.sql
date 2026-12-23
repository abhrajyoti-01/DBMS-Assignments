-- Assignment 2 - Question 2(c)
-- Find the names of the players who batted in only one match.

SELECT p.Fname || ' ' || p.Lname AS Player_Name
FROM Player p
JOIN Batting b ON p.Player_Id = b.Player_Id
GROUP BY p.Player_Id, p.Fname, p.Lname
HAVING COUNT(DISTINCT b.Match_Id) = 1;
