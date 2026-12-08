-- SBP-B03-C09-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q004 · Medium · Scenario · The lost update
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE credits (member_id integer PRIMARY KEY,
                      balance integer NOT NULL,
                      version integer NOT NULL);
INSERT INTO credits VALUES (301, 100, 1);

-- A read version 1 and saves first:
UPDATE credits SET balance = 150, version = version + 1
WHERE member_id = 301 AND version = 1;

-- B also read version 1, and now tries to save:
WITH b AS (
  UPDATE credits SET balance = 130, version = version + 1
  WHERE member_id = 301 AND version = 1
  RETURNING 1
)
SELECT (SELECT COUNT(*) FROM b) AS rows_b_updated,
       (SELECT balance FROM credits WHERE member_id = 301) AS balance;
