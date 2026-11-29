-- SBP-B01-C06-X012
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: ticket durations

SELECT ticket_id,
       opened_at,
       closed_at,
       closed_at - opened_at AS time_open
FROM support_tickets
WHERE closed_at IS NOT NULL
ORDER BY ticket_id;
