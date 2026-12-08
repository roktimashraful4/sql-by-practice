-- SBP-B03-C10-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q009 · Medium · Scenario · Do referred members subscribe more
-- model answer

SELECT (referred_by IS NOT NULL) AS referred,
       (signed_up_at < '2026-03-01') AS joined_before_march,
       COUNT(*) AS members,
       COUNT(*) FILTER (WHERE EXISTS (SELECT 1 FROM subscriptions AS s
                                      WHERE s.member_id = m.member_id)) AS subscribed
FROM members AS m
GROUP BY 1, 2
ORDER BY 1, 2;
