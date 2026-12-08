-- SBP-B03-A-X001
-- SQL Interview Mastery (Book 03) · Appendix A
-- a setup check
-- additional query in the answer

SELECT (SELECT COUNT(*) FROM members)                    AS members,
       (SELECT COUNT(*) FROM logins)                     AS logins,
       (SELECT COUNT(*) FROM workouts)                   AS workouts,
       (SELECT SUM(CASE status WHEN 'paid' THEN amount
                               WHEN 'refunded' THEN -amount
                               ELSE 0 END) FROM charges) AS net_cash,
       (SELECT COUNT(*) FROM staff WHERE left_on IS NULL) AS current_staff;
