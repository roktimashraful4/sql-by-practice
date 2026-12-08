-- SBP-B02-C10-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E010 · Medium · The constraint that didn't catch it
-- solution

CREATE UNIQUE INDEX leads_email_ci_key ON leads (LOWER(email));
