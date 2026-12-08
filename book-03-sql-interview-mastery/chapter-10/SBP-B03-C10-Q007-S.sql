-- SBP-B03-C10-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q007 · Medium · Code · Is the friends feature working
-- model answer

SELECT COUNT(*) AS requests,
       COUNT(*) FILTER (WHERE status = 'accepted') AS accepted,
       COUNT(*) FILTER (WHERE status = 'declined') AS declined,
       COUNT(*) FILTER (WHERE status = 'pending') AS pending,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'accepted')
             / COUNT(*) FILTER (WHERE status <> 'pending'), 1) AS acceptance_pct,
       ROUND((percentile_cont(0.5) WITHIN GROUP (
                ORDER BY EXTRACT(EPOCH FROM responded_at - sent_at) / 3600)
             )::numeric, 1) AS median_hours_to_respond
FROM friend_requests;
