-- SQL Problem Solving Workbook: load all three practice datasets.
-- Create the database first (see Appendix A):
--   CREATE DATABASE workbook TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';
-- then, from this folder:  psql -d workbook -f setup.sql
SET client_min_messages TO warning;  -- hide 'table does not exist, skipping' notices
\ir ../datasets/northstar/v1/schema.sql
\ir ../datasets/northstar/v1/seed-mini.sql
\ir ../datasets/northstar/v1/labs.sql
\ir ../datasets/bridgepoint/v1/schema.sql
\ir ../datasets/bridgepoint/v1/seed.sql
\ir ../datasets/peopleworks/v1/schema.sql
\ir ../datasets/peopleworks/v1/seed.sql
ALTER DATABASE workbook SET timezone TO 'UTC';
