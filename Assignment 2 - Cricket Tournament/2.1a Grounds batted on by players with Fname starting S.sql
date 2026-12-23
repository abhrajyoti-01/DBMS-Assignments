-- Assignment 2 - Question 1(a)
-- Find the ground of the matches batted by player whose Fname
-- is starting from 'S'.

SELECT DISTINCT m.Ground
FROM Match m
JOIN Batting b ON m.Match_Id = b.Match_Id
JOIN Player p ON b.Player_Id = p.Player_Id
WHERE p.Fname LIKE 'S%';
