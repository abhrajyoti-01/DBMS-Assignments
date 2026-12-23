-- Assignment 1 - Question 22
-- Display Roll_no, Name, Dept_Name of students who belong to
-- the Electrical department.

SELECT s.Roll_no, s.Name, d.Dept_name
FROM STUD_MEMBER s
JOIN DEPARTMENT d ON s.Dept_id = d.Dept_id
WHERE d.Dept_name = 'Electrical';
