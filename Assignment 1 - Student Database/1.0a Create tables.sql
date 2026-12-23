-- Assignment 1 - Setup
-- Create the STUD_MEMBER and DEPARTMENT tables without integrity constraints.
-- Only Name and Gender must not be NULL.
-- Dept_name is VARCHAR2(30) instead of VARCHAR2(20) because
-- 'Information technology' has 22 characters and would not fit.

CREATE TABLE STUD_MEMBER (
    Roll_no     VARCHAR2(16),
    Name        VARCHAR2(20) NOT NULL,
    Dept_id     NUMBER(2),
    Semester    NUMBER(1),
    Contact_no  NUMBER(10),
    Gender      VARCHAR2(1) NOT NULL
);

CREATE TABLE DEPARTMENT (
    Dept_id     NUMBER(2),
    Dept_name   VARCHAR2(30),
    Dept_loc    VARCHAR2(20)
);
