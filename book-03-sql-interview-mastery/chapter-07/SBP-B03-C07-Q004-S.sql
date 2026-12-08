-- SBP-B03-C07-Q004-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q004 · Easy · Concept · Types for money and time
-- model answer

SELECT 0.1::float8 + 0.2::float8 = 0.3::float8 AS float_adds_up,
       0.1::numeric + 0.2::numeric = 0.3::numeric AS numeric_adds_up;
