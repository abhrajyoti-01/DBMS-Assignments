-- Assignment 2 - Question 1(c)
-- Find the batting average of each Indian player along with
-- the Player_Id.

SELECT p.Player_Id, AVG(b.Nrun_sc) AS Batting_Average
FROM Player p
JOIN Batting b ON p.Player_Id = b.Player_Id
WHERE p.Country = 'India'
GROUP BY p.Player_Id
ORDER BY p.Player_Id;
