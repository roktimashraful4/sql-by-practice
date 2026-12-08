-- SBP-B03-C02-Q032-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q032 · Easy · Concept · CHAR, VARCHAR and TEXT
-- model answer

SELECT length('ab '::char(4)) AS char_length,
       length('ab '::varchar(4)) AS varchar_length;
