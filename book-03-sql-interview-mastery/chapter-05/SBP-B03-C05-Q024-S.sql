-- SBP-B03-C05-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q024 · Hard · Code · Gaps between a member's subscriptions
-- model answer

SELECT s.member_id, s.subscription_id, s.ended_on,
       n.next_start,
       n.next_start - s.ended_on AS gap_days
FROM subscriptions AS s
JOIN LATERAL (SELECT MIN(s2.started_on) AS next_start
              FROM subscriptions AS s2
              WHERE s2.member_id = s.member_id
                AND s2.started_on > s.started_on) AS n ON TRUE
WHERE n.next_start IS NOT NULL
ORDER BY s.member_id, s.started_on;
