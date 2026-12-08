-- SBP-B03-C07-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q002 · Easy · Concept · Tags in a comma-separated column
-- model answer

WITH w (workout_id, tags) AS (
  VALUES (1, 'run,outdoor'),
         (2, 'outdoor,trail-run'),
         (3, 'morning, run')
)
SELECT workout_id, tags,
       tags LIKE '%run%' AS like_says_run,
       'run' = ANY (string_to_array(tags, ',')) AS split_says_run
FROM w
ORDER BY workout_id;
