-- Assignment 1 - Question 14
-- Find students who are Female and studying in Semester 3.

SELECT *
FROM STUD_MEMBER
WHERE Gender = 'F'
  AND Semester = 3;
