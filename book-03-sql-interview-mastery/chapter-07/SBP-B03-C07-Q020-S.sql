-- SBP-B03-C07-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 07
-- Q020 · Hard · Code · Which team was she on that day
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE staff_team_history (
    staff_id   integer NOT NULL REFERENCES staff (staff_id),
    team_id    integer NOT NULL REFERENCES teams (team_id),
    valid_from date    NOT NULL,
    valid_to   date    NULL,
    PRIMARY KEY (staff_id, valid_from),
    CHECK (valid_to IS NULL OR valid_to > valid_from)
);

INSERT INTO staff_team_history VALUES
    (110, 1, '2024-01-15', '2025-07-01'),
    (110, 2, '2025-07-01', NULL);

SELECT d.as_of, h.team_id, t.team_name
FROM (VALUES (DATE '2025-06-30'), (DATE '2025-07-01')) AS d (as_of)
JOIN staff_team_history AS h
  ON h.staff_id = 110
 AND h.valid_from <= d.as_of
 AND (h.valid_to IS NULL OR d.as_of < h.valid_to)
JOIN teams AS t ON t.team_id = h.team_id
ORDER BY d.as_of;
