-- SBP-B01-C06-D001-E1
-- SQL by Practice, Book 01 · Chapter 06
-- SQL Detective evidence: Two parts, one code

SELECT part_code,
       CAST(part_code AS integer) AS tidy_code,
       description
FROM supplier_parts
WHERE CAST(part_code AS integer) = 742
ORDER BY part_code;
