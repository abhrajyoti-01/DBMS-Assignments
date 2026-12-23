-- Assignment 2 - Setup, Step 2
-- Add the foreign key constraints on Bowling and Batting.

ALTER TABLE Bowling ADD CONSTRAINT fk_bowling_match
FOREIGN KEY (Match_Id) REFERENCES Match(Match_Id);

ALTER TABLE Bowling ADD CONSTRAINT fk_bowling_player
FOREIGN KEY (Player_Id) REFERENCES Player(Player_Id);

ALTER TABLE Batting ADD CONSTRAINT fk_batting_match
FOREIGN KEY (Match_Id) REFERENCES Match(Match_Id);

ALTER TABLE Batting ADD CONSTRAINT fk_batting_player
FOREIGN KEY (Player_Id) REFERENCES Player(Player_Id);
