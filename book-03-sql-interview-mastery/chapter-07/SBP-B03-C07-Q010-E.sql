-- SBP-B03-C07-Q010-E
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q010 · Medium · Code · Only one open subscription per member
-- a statement that fails on purpose (the book prints its error)
-- This statement is expected to FAIL; the book prints the error it raises.

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B03-C07-Q010-A
CREATE UNIQUE INDEX one_open_subscription
    ON subscriptions (member_id)
 WHERE ended_on IS NULL;

-- This step
INSERT INTO subscriptions (subscription_id, member_id, plan, price, started_on, ended_on)
VALUES (7020, 301, 'annual', 120.00, '2026-03-20', NULL);
