-- SBP-B01-C11-E009
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Products in pricier categories

SELECT product_id, name, category_id
FROM products
WHERE category_id IN (SELECT category_id
                      FROM products
                      GROUP BY category_id
                      HAVING AVG(price) > 70)
ORDER BY product_id;
