-- SBP-B03-C09-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q012 · Expert · Scenario · The last spot in a class
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE live_classes (class_id integer PRIMARY KEY,
                           capacity integer NOT NULL,
                           booked integer NOT NULL DEFAULT 0,
                           CHECK (booked <= capacity));
INSERT INTO live_classes VALUES (1, 10, 8);

-- three requests for the last two spots, one after another:
UPDATE live_classes SET booked = booked + 1
WHERE class_id = 1 AND booked < capacity;
UPDATE live_classes SET booked = booked + 1
WHERE class_id = 1 AND booked < capacity;
WITH third AS (
  UPDATE live_classes SET booked = booked + 1
  WHERE class_id = 1 AND booked < capacity
  RETURNING booked
)
SELECT (SELECT COUNT(*) FROM third) AS third_request_got_spot,
       (SELECT booked FROM live_classes WHERE class_id = 1) AS booked;
