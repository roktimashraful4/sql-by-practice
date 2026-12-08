-- SBP-B01-C08-D003-S1
-- SQL by Practice, Book 01 · Chapter 08
-- SQL Detective: Every payment is a success

SELECT SUM(CASE WHEN status = 'succeeded' THEN 1 ELSE 0 END)
           AS successful,
       COUNT(*) AS attempts,
       ROUND(100.0 * SUM(CASE WHEN status = 'succeeded'
                              THEN 1 ELSE 0 END)
             / COUNT(*), 1) AS success_pct
FROM payments;
