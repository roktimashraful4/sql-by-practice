-- SBP-B03-C02-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q020 · Hard · Predict · Two NULLs in a UNIQUE column
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TEMP TABLE promo_codes (code text UNIQUE);
INSERT INTO promo_codes VALUES (NULL), (NULL);
SELECT COUNT(*) AS rows_stored
FROM promo_codes;
