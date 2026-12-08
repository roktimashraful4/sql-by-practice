-- SBP-B03-C11-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q008 · Medium · Debug · A March filter that lets January in
-- model answer

SELECT COUNT(*) FILTER (WHERE status = 'paid' OR status = 'refunded'
                          AND charged_at >= '2026-03-01') AS as_written,
       COUNT(*) FILTER (WHERE status IN ('paid', 'refunded')
                          AND charged_at >= '2026-03-01') AS intended
FROM charges;
