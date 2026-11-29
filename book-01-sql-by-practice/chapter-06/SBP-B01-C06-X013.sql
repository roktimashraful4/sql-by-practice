-- SBP-B01-C06-X013
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: approximate versus exact

SELECT CAST(0.1 AS float8) + CAST(0.2 AS float8) AS approximate,
       CAST(0.1 AS numeric) + CAST(0.2 AS numeric) AS exact;
