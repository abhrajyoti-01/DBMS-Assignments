-- Assignment 2 - Question 3(b)
-- Find out the name of a Srilankan bowler who has delivered
-- at least 2 maiden overs.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, SUM(b.Maidens) AS Total_Maidens
FROM Player p
JOIN Bowling b ON p.Player_Id = b.Player_Id
WHERE p.Country = 'Srilanka'
GROUP BY p.Player_Id, p.Fname, p.Lname
HAVING SUM(b.Maidens) >= 2;
