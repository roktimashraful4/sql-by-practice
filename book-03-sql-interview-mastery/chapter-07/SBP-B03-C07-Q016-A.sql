-- SBP-B03-C07-Q016-A
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q016 · Hard · Design · Modeling friendships
-- setup step of the answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE friendships (
    member_a integer NOT NULL REFERENCES members (member_id),
    member_b integer NOT NULL REFERENCES members (member_id),
    since    date    NOT NULL,
    PRIMARY KEY (member_a, member_b),
    CHECK (member_a < member_b)
);
