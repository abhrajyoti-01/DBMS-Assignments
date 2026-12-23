-- Assignment 2 - Question 2(d)
-- Find the name of the player who has taken the highest wickets in a
-- particular match and also find the ground where the player has
-- taken the wickets.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, m.Ground, b.Nwickets
FROM Bowling b
JOIN Player p ON b.Player_Id = p.Player_Id
JOIN Match m ON b.Match_Id = m.Match_Id
WHERE b.Nwickets = (SELECT MAX(Nwickets) FROM Bowling);
