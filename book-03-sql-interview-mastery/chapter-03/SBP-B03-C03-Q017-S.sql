-- SBP-B03-C03-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q017 · Medium · Code · Payments and workout minutes per member
-- model answer

SELECT m.member_id,
       COALESCE(p.paid, 0) AS total_paid,
       COALESCE(w.minutes, 0) AS workout_minutes
FROM members AS m
LEFT JOIN (SELECT s.member_id, SUM(c.amount) AS paid
           FROM subscriptions AS s
           JOIN charges AS c ON c.subscription_id = s.subscription_id
           WHERE c.status = 'paid'
           GROUP BY s.member_id) AS p ON p.member_id = m.member_id
LEFT JOIN (SELECT member_id, SUM(minutes) AS minutes
           FROM workouts
           GROUP BY member_id) AS w ON w.member_id = m.member_id
WHERE m.member_id IN (301, 302, 311)
ORDER BY m.member_id;
