-- Assignment 1 - Question 24
-- Display Name, Gender, Dept_Name, Dept_loc of female students
-- whose department is located in Barasat.

SELECT s.Name, s.Gender, d.Dept_name, d.Dept_loc
FROM STUD_MEMBER s
JOIN DEPARTMENT d ON s.Dept_id = d.Dept_id
WHERE s.Gender = 'F'
  AND d.Dept_loc = 'Barasat';
