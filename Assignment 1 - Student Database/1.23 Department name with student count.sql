-- Assignment 1 - Question 23
-- Find the total number of students in each department and display
-- Department Name with student count.
-- LEFT JOIN is used so a department with no students shows 0.

SELECT d.Dept_name, COUNT(s.Roll_no) AS Total_Students
FROM DEPARTMENT d
LEFT JOIN STUD_MEMBER s ON d.Dept_id = s.Dept_id
GROUP BY d.Dept_id, d.Dept_name
ORDER BY d.Dept_id;
