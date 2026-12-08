-- SBP-B03-C09-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q005 · Medium · Code · A job queue with SKIP LOCKED
-- model answer

-- This file changes data. Run it in a scratch database, or reload the data
-- afterward with setup.sql.

CREATE TABLE email_jobs (job_id integer PRIMARY KEY,
                         status text NOT NULL DEFAULT 'pending');
INSERT INTO email_jobs (job_id) SELECT g FROM generate_series(1, 3) AS g;

UPDATE email_jobs
SET status = 'running'
WHERE job_id = (SELECT job_id
                FROM email_jobs
                WHERE status = 'pending'
                ORDER BY job_id
                FOR UPDATE SKIP LOCKED
                LIMIT 1)
RETURNING job_id;
