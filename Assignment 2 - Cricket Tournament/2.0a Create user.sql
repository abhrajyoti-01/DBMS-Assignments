-- Assignment 2 - Setup, Step 1
-- Create a user with your name.
-- Run this file as SYSTEM. Change the user name and password if needed.
-- After this, connect as the new user and run all the other files.
-- Oracle 12c or later only: first run
-- ALTER SESSION SET CONTAINER = your_pdb_name

CREATE USER abhra IDENTIFIED BY abhra123
DEFAULT TABLESPACE users
QUOTA UNLIMITED ON users;

GRANT CONNECT, RESOURCE TO abhra;
