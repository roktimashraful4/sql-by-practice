-- SBP-B03-C03-Q031-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q031 · Hard · Code · Paid but never worked out
-- model answer

SELECT m.member_id, m.display_name
FROM members AS m
WHERE EXISTS (SELECT 1
              FROM subscriptions AS s
              JOIN charges AS c ON c.subscription_id = s.subscription_id
              WHERE s.member_id = m.member_id
                AND c.status = 'paid')
  AND NOT EXISTS (SELECT 1 FROM workouts AS w WHERE w.member_id = m.member_id)
ORDER BY m.member_id;
