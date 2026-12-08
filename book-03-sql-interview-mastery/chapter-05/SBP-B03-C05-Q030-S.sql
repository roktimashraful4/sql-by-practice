-- SBP-B03-C05-Q030-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q030 · Expert · Scenario · Three correct answers: defend one
-- model answer

SELECT COUNT(*) AS members_with_paid_charge
FROM members AS m
WHERE EXISTS (SELECT 1
              FROM subscriptions AS s
              JOIN charges AS c ON c.subscription_id = s.subscription_id
              WHERE s.member_id = m.member_id
                AND c.status = 'paid');
