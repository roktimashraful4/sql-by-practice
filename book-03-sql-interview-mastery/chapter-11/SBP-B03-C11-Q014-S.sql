-- SBP-B03-C11-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q014 · Hard · Debug · An UPDATE that touched everything
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

ALTER TABLE subscriptions ADD COLUMN last_paid_on date;

UPDATE subscriptions AS s
SET last_paid_on = p.last_paid
FROM (SELECT subscription_id, MAX(charged_at)::date AS last_paid
      FROM charges
      WHERE status = 'paid'
      GROUP BY subscription_id) AS p
WHERE p.subscription_id = s.subscription_id;

SELECT COUNT(*) FILTER (WHERE last_paid_on IS NOT NULL) AS filled,
       COUNT(DISTINCT last_paid_on) AS distinct_dates
FROM subscriptions;
