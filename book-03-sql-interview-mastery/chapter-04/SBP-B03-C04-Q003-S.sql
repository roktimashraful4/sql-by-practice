-- SBP-B03-C04-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q003 · Easy · Code · Money we actually collected
-- model answer

SELECT SUM(amount) AS naive_total,
       SUM(amount) FILTER (WHERE status = 'paid') AS paid,
       SUM(amount) FILTER (WHERE status = 'refunded') AS refunded,
       SUM(amount) FILTER (WHERE status = 'paid')
         - SUM(amount) FILTER (WHERE status = 'refunded') AS net_collected
FROM charges;
