-- SBP-B03-C02-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q011 · Easy · Concept · NULL, zero and the empty string
-- model answer

SELECT '' IS NULL AS empty_is_null,
       0 IS NULL AS zero_is_null,
       NULL + 5 AS null_plus_five,
       length('') AS empty_length;
