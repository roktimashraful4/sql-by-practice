-- SBP-B03-C03-Q017-X
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q017 · Medium · Code · Payments and workout minutes per member
-- the wrong answer the text discusses

SELECT SUM(c.amount) AS inflated_paid,
       SUM(w.minutes) AS inflated_minutes
FROM subscriptions AS s
JOIN charges AS c ON c.subscription_id = s.subscription_id
                 AND c.status = 'paid'
JOIN workouts AS w ON w.member_id = s.member_id
WHERE s.member_id = 301;
