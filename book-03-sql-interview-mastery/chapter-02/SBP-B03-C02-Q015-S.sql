-- SBP-B03-C02-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q015 · Medium · Concept · Three-valued logic in a sentence
-- model answer

SELECT NULL = NULL AS null_equals_null,
       NULL IS NULL AS null_is_null,
       (NULL = 1) OR TRUE AS unknown_or_true,
       (NULL = 1) AND FALSE AS unknown_and_false;
