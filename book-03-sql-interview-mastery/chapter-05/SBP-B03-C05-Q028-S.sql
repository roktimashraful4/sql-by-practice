-- SBP-B03-C05-Q028-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q028 · Expert · Code · Paid more than their referrer
-- model answer

WITH net AS (
    SELECT s.member_id,
           SUM(CASE c.status WHEN 'paid' THEN c.amount
                             WHEN 'refunded' THEN -c.amount
                             ELSE 0 END) AS amount
    FROM subscriptions AS s
    JOIN charges AS c ON c.subscription_id = s.subscription_id
    GROUP BY s.member_id
)
SELECT m.member_id,
       COALESCE(mine.amount, 0) AS member_net,
       m.referred_by,
       COALESCE(theirs.amount, 0) AS referrer_net
FROM members AS m
LEFT JOIN net AS mine ON mine.member_id = m.member_id
LEFT JOIN net AS theirs ON theirs.member_id = m.referred_by
WHERE m.referred_by IS NOT NULL
  AND COALESCE(mine.amount, 0) > COALESCE(theirs.amount, 0)
ORDER BY m.member_id;
