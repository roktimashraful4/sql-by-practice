-- SBP-B03-C09-Q009-E
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q009 · Hard · Code · A transfer that can't overdraw
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B03-C09-Q009-S
CREATE TABLE credits (member_id integer PRIMARY KEY,
                      balance integer NOT NULL CHECK (balance >= 0));
INSERT INTO credits VALUES (301, 100), (302, 50);

BEGIN;
SELECT member_id FROM credits
WHERE member_id IN (301, 302)
ORDER BY member_id
FOR UPDATE;

UPDATE credits SET balance = balance - 30 WHERE member_id = 301 AND balance >= 30;
UPDATE credits SET balance = balance + 30 WHERE member_id = 302;
COMMIT;

SELECT member_id, balance FROM credits ORDER BY member_id;

-- This step
UPDATE credits SET balance = balance - 500 WHERE member_id = 301;
