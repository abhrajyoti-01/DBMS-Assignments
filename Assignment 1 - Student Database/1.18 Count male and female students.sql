-- Assignment 1 - Question 18
-- Count the number of male and female students separately.

SELECT Gender, COUNT(*) AS Total_Students
FROM STUD_MEMBER
GROUP BY Gender;
