-- SBP-B01-C08-E010
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Products per price band

SELECT CASE
           WHEN price IS NULL THEN 'unpriced'
           WHEN price < 50    THEN 'budget'
           WHEN price <= 100  THEN 'standard'
           ELSE 'premium'
       END AS price_band,
       COUNT(*) AS product_count
FROM products
GROUP BY price_band
ORDER BY price_band;
