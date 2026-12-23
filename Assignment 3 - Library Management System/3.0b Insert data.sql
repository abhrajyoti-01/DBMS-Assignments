-- Assignment 3 - Setup
-- Insert sample data into all the library tables.

-- Authors
INSERT INTO Authors VALUES (1, 'Abraham Silberschatz');
INSERT INTO Authors VALUES (2, 'Ramez Elmasri');
INSERT INTO Authors VALUES (3, 'Andrew Tanenbaum');
INSERT INTO Authors VALUES (4, 'Thomas Cormen');
INSERT INTO Authors VALUES (5, 'Herbert Schildt');
INSERT INTO Authors VALUES (6, 'Behrouz Forouzan');
INSERT INTO Authors VALUES (7, 'Dennis Ritchie');
INSERT INTO Authors VALUES (8, 'James Kurose');
INSERT INTO Authors VALUES (9, 'Donald Knuth');

-- Categories
INSERT INTO Categories VALUES (1, 'Database');
INSERT INTO Categories VALUES (2, 'Operating System');
INSERT INTO Categories VALUES (3, 'Networking');
INSERT INTO Categories VALUES (4, 'Programming');
INSERT INTO Categories VALUES (5, 'Algorithms');

-- Books (Book_Id, Title, Author_Id, Category_Id, Total_Copies, Available_Copies)
INSERT INTO Books VALUES (101, 'Database System Concepts', 1, 1, 4, 4);
INSERT INTO Books VALUES (102, 'Fundamentals of Database Systems', 2, 1, 3, 3);
INSERT INTO Books VALUES (103, 'Operating System Concepts', 1, 2, 3, 3);
INSERT INTO Books VALUES (104, 'Modern Operating Systems', 3, 2, 2, 2);
INSERT INTO Books VALUES (105, 'Computer Networks', 3, 3, 3, 3);
INSERT INTO Books VALUES (106, 'Data Communications and Networking', 6, 3, 2, 2);
INSERT INTO Books VALUES (107, 'The C Programming Language', 7, 4, 5, 5);
INSERT INTO Books VALUES (108, 'Java The Complete Reference', 5, 4, 3, 3);
INSERT INTO Books VALUES (109, 'Introduction to Algorithms', 4, 5, 2, 2);
INSERT INTO Books VALUES (110, 'Computer Networking A Top Down Approach', 8, 3, 2, 2);
INSERT INTO Books VALUES (111, 'Teach Yourself C', 5, 4, 2, 2);
INSERT INTO Books VALUES (112, 'The Art of Computer Programming', 9, 5, 1, 1);

-- Members
INSERT INTO Members VALUES (501, 'Rohan Das', 'Student', '9830000001', DATE '2025-08-01');
INSERT INTO Members VALUES (502, 'Sneha Roy', 'Student', '9830000002', DATE '2025-08-01');
INSERT INTO Members VALUES (503, 'Arjun Sen', 'Student', '9830000003', DATE '2025-08-04');
INSERT INTO Members VALUES (504, 'Priya Ghosh', 'Student', '9830000004', DATE '2025-08-05');
INSERT INTO Members VALUES (505, 'Subir Paul', 'Faculty', '9830000005', DATE '2025-07-15');
INSERT INTO Members VALUES (506, 'Moumita Dey', 'Student', '9830000006', DATE '2025-08-11');
INSERT INTO Members VALUES (507, 'Tanmoy Bera', 'Student', '9830000007', DATE '2026-08-03');

-- Issues (loan period is 15 days, fine is filled in by file 3.0c)
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1001, 101, 501, DATE '2025-11-03', DATE '2025-11-18', DATE '2025-11-24');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1002, 101, 502, DATE '2026-01-05', DATE '2026-01-20', DATE '2026-01-18');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1003, 107, 501, DATE '2026-01-08', DATE '2026-01-23', DATE '2026-01-29');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1004, 105, 503, DATE '2026-01-12', DATE '2026-01-27', DATE '2026-01-25');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1005, 102, 502, DATE '2026-01-19', DATE '2026-02-03', DATE '2026-02-02');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1006, 101, 503, DATE '2026-02-02', DATE '2026-02-17', DATE '2026-02-27');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1007, 107, 504, DATE '2026-02-09', DATE '2026-02-24', DATE '2026-02-20');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1008, 109, 501, DATE '2026-02-10', DATE '2026-02-25', DATE '2026-02-24');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1009, 101, 505, DATE '2026-03-02', DATE '2026-03-17', DATE '2026-03-16');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1010, 108, 504, DATE '2026-03-05', DATE '2026-03-20', DATE '2026-03-24');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1011, 107, 501, DATE '2026-03-09', DATE '2026-03-24', DATE '2026-03-22');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1012, 102, 505, DATE '2026-03-17', DATE '2026-04-01', DATE '2026-03-30');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1013, 103, 502, DATE '2026-04-06', DATE '2026-04-21', DATE '2026-04-20');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1014, 107, 501, DATE '2026-04-13', DATE '2026-04-28', DATE '2026-04-27');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1015, 105, 502, DATE '2026-05-04', DATE '2026-05-19', DATE '2026-05-15');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1016, 101, 503, DATE '2026-05-11', DATE '2026-05-26', DATE '2026-06-15');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1017, 107, 506, DATE '2026-06-01', DATE '2026-06-16', DATE '2026-06-14');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1018, 105, 504, DATE '2026-06-08', DATE '2026-06-23', DATE '2026-06-22');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1019, 104, 503, DATE '2026-07-06', DATE '2026-07-21', DATE '2026-07-20');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1020, 109, 505, DATE '2026-07-13', DATE '2026-07-28', DATE '2026-07-26');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1021, 109, 502, DATE '2026-08-03', DATE '2026-08-18', DATE '2026-08-17');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1022, 101, 506, DATE '2026-08-10', DATE '2026-08-25', DATE '2026-08-31');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1023, 105, 506, DATE '2026-09-07', DATE '2026-09-22', DATE '2026-09-21');
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1024, 106, 506, DATE '2026-10-05', DATE '2026-10-20', NULL);
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1025, 103, 504, DATE '2026-11-02', DATE '2026-11-17', NULL);

-- Two recent issues, dated from today so they stay recent whenever this is run
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1026, 102, 501, TRUNC(SYSDATE) - 5, TRUNC(SYSDATE) + 10, NULL);
INSERT INTO Issues (Issue_Id, Book_Id, Member_Id, Issue_Date, Due_Date, Return_Date)
VALUES (1027, 108, 503, TRUNC(SYSDATE) - 20, TRUNC(SYSDATE) - 5, NULL);

COMMIT;
