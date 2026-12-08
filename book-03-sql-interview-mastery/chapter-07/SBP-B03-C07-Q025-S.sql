-- SBP-B03-C07-Q025-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q025 · Expert · Scenario · Changing a column on a busy table
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

ALTER TABLE charges ADD COLUMN amount_cents bigint;

UPDATE charges
SET amount_cents = (amount * 100)::bigint
WHERE amount_cents IS NULL;

ALTER TABLE charges
  ADD CONSTRAINT charges_amount_cents_not_null
  CHECK (amount_cents IS NOT NULL) NOT VALID;
ALTER TABLE charges VALIDATE CONSTRAINT charges_amount_cents_not_null;
ALTER TABLE charges ALTER COLUMN amount_cents SET NOT NULL;

SELECT COUNT(*) AS charges,
       COUNT(*) FILTER (WHERE amount_cents <> amount * 100) AS mismatched,
       (SELECT is_nullable FROM information_schema.columns
        WHERE table_name = 'charges' AND column_name = 'amount_cents') AS nullable
FROM charges;
