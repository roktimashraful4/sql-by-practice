-- SBP-B03-C03-Q026-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q026 · Hard · Code · Mutual friends
-- model answer

WITH friends AS (
    SELECT sender_id AS member_id, receiver_id AS friend_id
    FROM friend_requests WHERE status = 'accepted'
    UNION
    SELECT receiver_id, sender_id
    FROM friend_requests WHERE status = 'accepted'
)
SELECT a.friend_id, m.display_name
FROM friends AS a
JOIN friends AS b ON b.friend_id = a.friend_id
JOIN members AS m ON m.member_id = a.friend_id
WHERE a.member_id = 301
  AND b.member_id = 304
ORDER BY a.friend_id;
