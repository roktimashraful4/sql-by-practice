-- SBP-B03-C10-Q010-T
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q010 · Hard · Scenario · Reading the pricing experiment
-- additional query in the answer

SELECT member_id, COUNT(*) AS assignments,
       string_agg(variant, ' then ' ORDER BY assigned_at) AS variants
FROM experiment_assignments
WHERE experiment = 'pricing_v2'
GROUP BY member_id
HAVING COUNT(*) > 1;
