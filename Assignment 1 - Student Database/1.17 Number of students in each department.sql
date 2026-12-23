-- Assignment 1 - Question 17
-- Find the number of students in each department.

SELECT Dept_id, COUNT(*) AS Total_Students
FROM STUD_MEMBER
GROUP BY Dept_id
ORDER BY Dept_id;
