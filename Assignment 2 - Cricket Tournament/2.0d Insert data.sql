-- Assignment 2 - Setup, Step 3
-- Insert the given data. Match and Player come first because
-- Bowling and Batting refer to them.

-- (a) Match
INSERT INTO Match VALUES (2475, 'Austrilia', 'India', 'Melbourn', TO_DATE('10-FEB-2008', 'DD-MON-YYYY'), 'Team2');
INSERT INTO Match VALUES (2576, 'India', 'Srilanka', 'Adeliaide', TO_DATE('19-FEB-2008', 'DD-MON-YYYY'), 'Team1');
INSERT INTO Match VALUES (2677, 'Austrilia', 'India', 'Sydney', TO_DATE('02-MAR-2008', 'DD-MON-YYYY'), 'Team1');
INSERT INTO Match VALUES (2778, 'Austrilia', 'Srilanka', 'Brisbane', TO_DATE('04-MAR-2008', 'DD-MON-YYYY'), 'Team2');
INSERT INTO Match VALUES (2879, 'Srilanka', 'India', 'Colombo', TO_DATE('27-AUG-2008', 'DD-MON-YYYY'), 'Team2');

-- (b) Player
INSERT INTO Player VALUES (49001, 'Tendulkar', 'Sachin', 'India', 1973, 'Mumbai', 1986);
INSERT INTO Player VALUES (49002, 'Dravid', 'Rahul', 'India', 1973, 'Indore', 1996);
INSERT INTO Player VALUES (59001, 'Vass', 'Chaminda', 'Srilanka', 1974, 'Mattumagala', 1994);
INSERT INTO Player VALUES (59002, 'Jayasuriya', 'Sanath', 'Srilanka', 1969, 'Matara', 1991);
INSERT INTO Player VALUES (69001, 'Lee', 'Brett', 'Austrilia', 1976, 'Wollongong', 1999);
INSERT INTO Player VALUES (69002, 'Symonds', 'Andrew', 'Austrilia', 1975, 'Birminghum', 2004);

-- (c) Bowling
INSERT INTO Bowling VALUES (2576, 59001, 8, 3, 58, 1);
INSERT INTO Bowling VALUES (2677, 69001, 10, 1, 27, 3);
INSERT INTO Bowling VALUES (2879, 49002, 7, 0, 44, 0);
INSERT INTO Bowling VALUES (2576, 49001, 3, 2, 15, 1);
INSERT INTO Bowling VALUES (2778, 59001, 7, 1, 20, 5);

-- (d) Batting
INSERT INTO Batting VALUES (2677, 49001, 60);
INSERT INTO Batting VALUES (2778, 59002, 71);
INSERT INTO Batting VALUES (2879, 59001, 60);
INSERT INTO Batting VALUES (2778, 69002, 17);
INSERT INTO Batting VALUES (2879, 59002, 45);
INSERT INTO Batting VALUES (2576, 49001, 36);
INSERT INTO Batting VALUES (2475, 49002, 72);

COMMIT;
