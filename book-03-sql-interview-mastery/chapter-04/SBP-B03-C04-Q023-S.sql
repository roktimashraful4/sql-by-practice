-- SBP-B03-C04-Q023-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q023 · Hard · Predict · A conversion rate of zero
-- model answer

SELECT COUNT(DISTINCT member_id) FILTER (WHERE event_name = 'subscribe')
       / COUNT(DISTINCT member_id) FILTER (WHERE event_name = 'view_pricing')
         AS integer_ratio,
       ROUND(COUNT(DISTINCT member_id) FILTER (WHERE event_name = 'subscribe')::numeric
             / COUNT(DISTINCT member_id) FILTER (WHERE event_name = 'view_pricing'), 3)
         AS numeric_ratio
FROM app_events;
