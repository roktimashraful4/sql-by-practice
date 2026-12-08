-- SBP-B03-C06-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q011 · Expert · Code · Leaderboard with my rank
-- model answer

WITH totals AS (
  SELECT e.member_id, m.display_name,
         COALESCE(SUM(w.minutes), 0) AS minutes
  FROM challenge_entries AS e
  JOIN challenges AS c ON c.challenge_id = e.challenge_id
  JOIN members AS m ON m.member_id = e.member_id
  LEFT JOIN workouts AS w
         ON w.member_id = e.member_id
        AND w.started_at >= c.starts_on
        AND w.started_at < c.ends_on + 1
  WHERE e.challenge_id = 41
  GROUP BY e.member_id, m.display_name
),
ranked AS (
  SELECT *,
         RANK() OVER (ORDER BY minutes DESC) AS place,
         LAG(minutes) OVER (ORDER BY minutes DESC, member_id) - minutes AS behind_next
  FROM totals
)
SELECT place, member_id, display_name, minutes, behind_next
FROM ranked
WHERE place <= 3 OR member_id = 302
ORDER BY place, member_id;
