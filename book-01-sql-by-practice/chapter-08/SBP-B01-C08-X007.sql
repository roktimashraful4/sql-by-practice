-- SBP-B01-C08-X007
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: a rate computed three ways

SELECT SUM(CASE WHEN status = 'succeeded' THEN 1 ELSE 0 END) AS succeeded,
       COUNT(*) AS attempts,
       SUM(CASE WHEN status = 'succeeded' THEN 1 ELSE 0 END)
         / COUNT(*) AS integer_rate,
       ROUND(100.0 * SUM(CASE WHEN status = 'succeeded'
                              THEN 1 ELSE 0 END)
             / COUNT(*), 1) AS success_pct
FROM payments;
