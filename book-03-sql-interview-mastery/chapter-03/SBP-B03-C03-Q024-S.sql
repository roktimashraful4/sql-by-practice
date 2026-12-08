-- SBP-B03-C03-Q024-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q024 · Hard · Code · Friend count, both directions
-- model answer

SELECT member_id, COUNT(*) AS friends
FROM (SELECT sender_id AS member_id, receiver_id AS friend_id
      FROM friend_requests WHERE status = 'accepted'
      UNION
      SELECT receiver_id, sender_id
      FROM friend_requests WHERE status = 'accepted') AS f
GROUP BY member_id
ORDER BY friends DESC, member_id;
