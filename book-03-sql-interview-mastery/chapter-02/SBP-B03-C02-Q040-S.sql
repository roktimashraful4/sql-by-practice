-- SBP-B03-C02-Q040-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q040 · Hard · Predict · Money in floating point
-- model answer

SELECT 0.1::double precision + 0.2::double precision AS float_sum,
       0.1::double precision + 0.2::double precision
         = 0.3::double precision AS float_equals,
       0.1 + 0.2 AS numeric_sum;
