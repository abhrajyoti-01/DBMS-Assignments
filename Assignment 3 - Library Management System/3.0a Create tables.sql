-- Assignment 3 - Setup
-- Create the Library Management System tables.

CREATE TABLE Authors (
    Author_Id     NUMBER(4) PRIMARY KEY,
    Author_Name   VARCHAR2(40) NOT NULL
);

CREATE TABLE Categories (
    Category_Id    NUMBER(4) PRIMARY KEY,
    Category_Name  VARCHAR2(30) NOT NULL UNIQUE
);

CREATE TABLE Books (
    Book_Id           NUMBER(4) PRIMARY KEY,
    Title             VARCHAR2(60) NOT NULL,
    Author_Id         NUMBER(4) NOT NULL REFERENCES Authors(Author_Id),
    Category_Id       NUMBER(4) NOT NULL REFERENCES Categories(Category_Id),
    Total_Copies      NUMBER(3) NOT NULL,
    Available_Copies  NUMBER(3) NOT NULL,
    CONSTRAINT chk_copies CHECK (Available_Copies BETWEEN 0 AND Total_Copies)
);

CREATE TABLE Members (
    Member_Id     NUMBER(4) PRIMARY KEY,
    Member_Name   VARCHAR2(40) NOT NULL,
    Member_Type   VARCHAR2(10) NOT NULL,
    Phone         VARCHAR2(10) UNIQUE,
    Reg_Date      DATE NOT NULL,
    CONSTRAINT chk_member_type CHECK (Member_Type IN ('Student', 'Faculty'))
);

-- Return_Date is NULL while the book is still with the member
CREATE TABLE Issues (
    Issue_Id      NUMBER(6) PRIMARY KEY,
    Book_Id       NUMBER(4) NOT NULL REFERENCES Books(Book_Id),
    Member_Id     NUMBER(4) NOT NULL REFERENCES Members(Member_Id),
    Issue_Date    DATE NOT NULL,
    Due_Date      DATE NOT NULL,
    Return_Date   DATE,
    Fine_Amount   NUMBER(8,2) DEFAULT 0 NOT NULL,
    CONSTRAINT chk_due_date CHECK (Due_Date >= Issue_Date),
    CONSTRAINT chk_return_date CHECK (Return_Date >= Issue_Date),
    CONSTRAINT chk_fine CHECK (Fine_Amount >= 0)
);
