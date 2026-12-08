-- SBP-B03-C08-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 08
-- Q012 · Hard · Code · A partial index for failed charges
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE INDEX charges_failed_idx ON charges (charged_at)
WHERE status = 'failed';

SELECT charge_id, subscription_id, charged_at::date AS failed_on
FROM charges
WHERE status = 'failed'
ORDER BY charged_at;
