-- Assignment 2 - Setup, Step 1
-- Create the Match, Player, Bowling and Batting tables.

CREATE TABLE Match (
    Match_Id    NUMBER(4) PRIMARY KEY,
    Team1       VARCHAR2(20),
    Team2       VARCHAR2(20),
    Ground      VARCHAR2(20),
    Play_Date   DATE,
    Winner      VARCHAR2(10)
);

CREATE TABLE Player (
    Player_Id   NUMBER(5) PRIMARY KEY,
    Lname       VARCHAR2(20),
    Fname       VARCHAR2(20),
    Country     VARCHAR2(20),
    Yborn       NUMBER(4),
    Bplace      VARCHAR2(20),
    Ftest       NUMBER(4)
);

CREATE TABLE Bowling (
    Match_Id    NUMBER(4),
    Player_Id   NUMBER(5),
    Novers      NUMBER(3),
    Maidens     NUMBER(3),
    Nrun_rcv    NUMBER(4),
    Nwickets    NUMBER(2)
);

CREATE TABLE Batting (
    Match_Id    NUMBER(4),
    Player_Id   NUMBER(5),
    Nrun_sc     NUMBER(4)
);
