-- SBP-B01-C15-D003-E1
-- SQL by Practice, Book 01 · Chapter 15
-- SQL Detective evidence: March's refunds landed in February

SELECT date_trunc('month', p.paid_at) AS month_start,
       SUM(r.amount)                  AS refunded
FROM refunds AS r
JOIN payments AS p ON p.payment_id = r.payment_id
WHERE r.status = 'succeeded'
GROUP BY date_trunc('month', p.paid_at)
ORDER BY month_start;
