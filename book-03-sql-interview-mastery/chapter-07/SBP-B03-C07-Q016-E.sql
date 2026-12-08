-- SBP-B03-C07-Q016-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q016 · Hard · Design · Modeling friendships
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B03-C07-Q016-A
CREATE TABLE friendships (
    member_a integer NOT NULL REFERENCES members (member_id),
    member_b integer NOT NULL REFERENCES members (member_id),
    since    date    NOT NULL,
    PRIMARY KEY (member_a, member_b),
    CHECK (member_a < member_b)
);

-- This step
INSERT INTO friendships (member_a, member_b, since)
VALUES (302, 301, '2026-03-01');
