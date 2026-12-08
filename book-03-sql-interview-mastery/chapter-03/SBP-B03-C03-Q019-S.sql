-- SBP-B03-C03-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q019 · Medium · Debug · Friendships counted twice
-- model answer

SELECT COUNT(*) AS accepted_requests,
       COUNT(DISTINCT (LEAST(sender_id, receiver_id),
                       GREATEST(sender_id, receiver_id))) AS friendships
FROM friend_requests
WHERE status = 'accepted';
