-- Assignment 1 - Question 21
-- Display Student Name, Department Name, and Department Location
-- for all students.

SELECT s.Name, d.Dept_name, d.Dept_loc
FROM STUD_MEMBER s
LEFT JOIN DEPARTMENT d ON s.Dept_id = d.Dept_id;
