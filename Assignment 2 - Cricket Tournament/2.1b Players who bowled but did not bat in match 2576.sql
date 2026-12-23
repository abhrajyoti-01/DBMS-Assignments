-- Assignment 2 - Question 1(b)
-- Find Id's of player that have bowled in the match 2576
-- but not have batted.

SELECT Player_Id
FROM Bowling
WHERE Match_Id = 2576
MINUS
SELECT Player_Id
FROM Batting
WHERE Match_Id = 2576;
