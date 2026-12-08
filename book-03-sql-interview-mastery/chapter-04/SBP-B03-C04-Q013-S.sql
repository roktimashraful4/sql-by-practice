-- SBP-B03-C04-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q013 · Medium · Code · Share of members who ever subscribed
-- model answer

SELECT COUNT(DISTINCT s.member_id) AS subscribed,
       (SELECT COUNT(*) FROM members) AS all_members,
       ROUND(100.0 * COUNT(DISTINCT s.member_id)
             / (SELECT COUNT(*) FROM members), 1) AS pct
FROM subscriptions AS s;
