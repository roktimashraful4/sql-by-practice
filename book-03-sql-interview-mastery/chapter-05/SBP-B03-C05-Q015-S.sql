-- SBP-B03-C05-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q015 · Medium · Code · Viewed pricing, never subscribed
-- model answer

SELECT member_id FROM app_events WHERE event_name = 'view_pricing'
EXCEPT
SELECT member_id FROM app_events WHERE event_name = 'subscribe'
ORDER BY member_id;
