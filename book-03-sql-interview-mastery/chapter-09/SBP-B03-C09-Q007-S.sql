-- SBP-B03-C09-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 09
-- Q007 · Medium · Code · Savepoints
-- model answer

CREATE TABLE import_rows (id integer PRIMARY KEY, note text);

BEGIN;
INSERT INTO import_rows VALUES (1, 'good');
SAVEPOINT row_2;
INSERT INTO import_rows VALUES (2, 'turned out bad');
ROLLBACK TO SAVEPOINT row_2;
INSERT INTO import_rows VALUES (3, 'good');
COMMIT;

SELECT id, note FROM import_rows ORDER BY id;
