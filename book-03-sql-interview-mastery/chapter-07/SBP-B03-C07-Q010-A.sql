-- SBP-B03-C07-Q010-A
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q010 · Medium · Code · Only one open subscription per member
-- setup step of the answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE UNIQUE INDEX one_open_subscription
    ON subscriptions (member_id)
 WHERE ended_on IS NULL;
