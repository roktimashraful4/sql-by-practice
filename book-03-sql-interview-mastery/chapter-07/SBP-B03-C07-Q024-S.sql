-- SBP-B03-C07-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q024 · Expert · Design · Billing with mid-cycle upgrades
-- model answer

SELECT old.price AS monthly_price,
       new.price AS annual_price,
       old.ended_on - old.started_on AS days_in_period,
       old.ended_on - new.started_on AS unused_days,
       ROUND(old.price * (old.ended_on - new.started_on)
                       / (old.ended_on - old.started_on), 2) AS credit,
       new.price - ROUND(old.price * (old.ended_on - new.started_on)
                                   / (old.ended_on - old.started_on), 2) AS due_now
FROM subscriptions AS old
JOIN subscriptions AS new ON new.subscription_id = 7012
WHERE old.subscription_id = 7011;
