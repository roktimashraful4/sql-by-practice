-- SQL Interview Mastery: load the practice data (Kestrel, plus Bridgepoint and Northstar).
-- Create the database first (see Appendix A):
--   CREATE DATABASE interview TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';
-- then, from this folder:  psql -d interview -f setup.sql
SET client_min_messages TO warning;  -- hide 'table does not exist, skipping' notices
\ir ../datasets/northstar/v1/schema.sql
\ir ../datasets/northstar/v1/seed-mini.sql
\ir ../datasets/northstar/v1/labs.sql
\ir ../datasets/bridgepoint/v1/schema.sql
\ir ../datasets/bridgepoint/v1/seed.sql
\ir ../datasets/kestrel/v1/schema.sql
\ir ../datasets/kestrel/v1/seed.sql
-- Work in UTC, like the book (applies from your next connection):
ALTER DATABASE :"DBNAME" SET timezone TO 'UTC';
