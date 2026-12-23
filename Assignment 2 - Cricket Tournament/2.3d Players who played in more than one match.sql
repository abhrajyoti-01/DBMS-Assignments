-- Assignment 2 - Question 3(d)
-- Find the names of the players who played in more than one matches.
-- A player has played a match if he batted or bowled in it.
-- UNION removes the duplicate when he did both in the same match.

SELECT p.Fname || ' ' || p.Lname AS Player_Name, COUNT(*) AS Matches_Played
FROM Player p
JOIN (SELECT Match_Id, Player_Id FROM Batting
      UNION
      SELECT Match_Id, Player_Id FROM Bowling) x
  ON p.Player_Id = x.Player_Id
GROUP BY p.Player_Id, p.Fname, p.Lname
HAVING COUNT(*) > 1;
