-- Assignment 2 - Question 3(a)
-- Find the ground where Sachin Tendulkar has scored his highest run.

SELECT m.Ground, b.Nrun_sc
FROM Batting b
JOIN Player p ON b.Player_Id = p.Player_Id
JOIN Match m ON b.Match_Id = m.Match_Id
WHERE p.Fname = 'Sachin'
  AND p.Lname = 'Tendulkar'
  AND b.Nrun_sc = (SELECT MAX(b2.Nrun_sc)
                   FROM Batting b2
                   WHERE b2.Player_Id = p.Player_Id);
