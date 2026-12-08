-- SBP-B03-C11-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q020 · Expert · Debug · The Yoga Week leaderboard
-- model answer

WITH totals AS (
  SELECT e.member_id, m.display_name,
         COALESCE(SUM(w.minutes), 0) AS yoga_minutes
  FROM challenge_entries AS e
  JOIN challenges AS c ON c.challenge_id = e.challenge_id
  JOIN members AS m ON m.member_id = e.member_id
  LEFT JOIN workouts AS w
         ON w.member_id = e.member_id
        AND w.activity = 'yoga'
        AND w.started_at >= c.starts_on
        AND w.started_at < c.ends_on + 1
  WHERE e.challenge_id = 42
  GROUP BY e.member_id, m.display_name
),
ranked AS (
  SELECT *, RANK() OVER (ORDER BY yoga_minutes DESC) AS place
  FROM totals
)
SELECT place, member_id, display_name, yoga_minutes
FROM ranked
WHERE place <= 3
ORDER BY place, member_id;
