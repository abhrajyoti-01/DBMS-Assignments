-- Assignment 2 - Question 1(d)
-- Find the name of that player who has bowled highest number of
-- overs and also find the ground where he has bowled.

-- Highest number of overs in a single match
SELECT p.Fname || ' ' || p.Lname AS Player_Name, m.Ground, b.Novers
FROM Bowling b
JOIN Player p ON b.Player_Id = p.Player_Id
JOIN Match m ON b.Match_Id = m.Match_Id
WHERE b.Novers = (SELECT MAX(Novers) FROM Bowling);

-- Alternative: highest total overs over all matches
SELECT p.Fname || ' ' || p.Lname AS Player_Name, m.Ground, b.Novers
FROM Bowling b
JOIN Player p ON b.Player_Id = p.Player_Id
JOIN Match m ON b.Match_Id = m.Match_Id
WHERE b.Player_Id IN (
    SELECT Player_Id
    FROM Bowling
    GROUP BY Player_Id
    HAVING SUM(Novers) = (
        SELECT MAX(Total_Overs)
        FROM (SELECT SUM(Novers) AS Total_Overs
              FROM Bowling
              GROUP BY Player_Id)
    )
);
