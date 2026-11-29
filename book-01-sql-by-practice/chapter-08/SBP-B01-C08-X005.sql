-- SBP-B01-C08-X005
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: price bands with NULL handled first

SELECT product_id,
       price,
       CASE
           WHEN price IS NULL THEN 'unpriced'
           WHEN price < 50    THEN 'budget'
           WHEN price <= 100  THEN 'standard'
           ELSE 'premium'
       END AS price_band
FROM products
ORDER BY price_band, product_id;
