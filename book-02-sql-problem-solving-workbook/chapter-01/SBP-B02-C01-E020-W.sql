-- SBP-B02-C01-E020-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E020 · Medium · Warm leads from two channels
-- verification query (not printed; produces a number quoted in the text)

SELECT lead_id FROM leads
WHERE source = 'referral' OR source = 'event' AND score > 70;
