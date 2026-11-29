-- SBP-B01-C08-X004
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: price bands

SELECT product_id,
       price,
       CASE
           WHEN price < 50   THEN 'budget'
           WHEN price <= 100 THEN 'standard'
           ELSE 'premium'
       END AS price_band
FROM products
ORDER BY product_id;
