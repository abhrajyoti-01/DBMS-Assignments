-- Assignment 1 - Question 11
-- Display students whose Contact_no starts with '12'.

SELECT *
FROM STUD_MEMBER
WHERE TO_CHAR(Contact_no) LIKE '12%';
