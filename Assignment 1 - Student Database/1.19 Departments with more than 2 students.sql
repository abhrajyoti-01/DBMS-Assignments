-- Assignment 1 - Question 19
-- Display Department ID and total students in each department
-- where student count is more than 2.

SELECT Dept_id, COUNT(*) AS Total_Students
FROM STUD_MEMBER
GROUP BY Dept_id
HAVING COUNT(*) > 2
ORDER BY Dept_id;
