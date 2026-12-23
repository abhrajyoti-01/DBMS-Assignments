-- Assignment 1 - Question 20
-- Find the number of students in each semester, sorted by semester number.

SELECT Semester, COUNT(*) AS Total_Students
FROM STUD_MEMBER
GROUP BY Semester
ORDER BY Semester;
