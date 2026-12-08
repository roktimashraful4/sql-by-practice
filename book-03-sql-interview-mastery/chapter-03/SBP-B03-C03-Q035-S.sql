-- SBP-B03-C03-Q035-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q035 · Expert · Scenario · One row per member from four sources
-- model answer

WITH l AS (SELECT member_id, COUNT(*) AS logins
           FROM logins GROUP BY member_id),
     w AS (SELECT member_id, SUM(minutes) AS minutes
           FROM workouts GROUP BY member_id),
     p AS (SELECT s.member_id,
                  SUM(CASE c.status WHEN 'paid' THEN c.amount
                                    WHEN 'refunded' THEN -c.amount
                                    ELSE 0 END) AS net_paid
           FROM subscriptions AS s
           JOIN charges AS c ON c.subscription_id = s.subscription_id
           GROUP BY s.member_id),
     f AS (SELECT member_id, COUNT(*) AS friends
           FROM (SELECT sender_id AS member_id, receiver_id AS friend_id
                 FROM friend_requests WHERE status = 'accepted'
                 UNION
                 SELECT receiver_id, sender_id
                 FROM friend_requests WHERE status = 'accepted') AS x
           GROUP BY member_id)
SELECT m.member_id,
       COALESCE(l.logins, 0) AS logins,
       COALESCE(w.minutes, 0) AS workout_minutes,
       COALESCE(p.net_paid, 0.00) AS net_paid,
       COALESCE(f.friends, 0) AS friends
FROM members AS m
LEFT JOIN l ON l.member_id = m.member_id
LEFT JOIN w ON w.member_id = m.member_id
LEFT JOIN p ON p.member_id = m.member_id
LEFT JOIN f ON f.member_id = m.member_id
ORDER BY m.member_id;
