-- SBP-B02-C03-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E005 · Easy · How complete is the lead data?
-- solution

SELECT COUNT(*)         AS total_leads,
       COUNT(score)     AS scored,
       COUNT(est_value) AS valued
FROM leads;
