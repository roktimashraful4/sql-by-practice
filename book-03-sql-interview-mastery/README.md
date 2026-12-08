# Book 03 · SQL Interview Mastery — companion files

Every query in the book's answers is here as its own file, named by its stable ID.
`SBP-B03-C06-Q022-S` is the model answer to book 3, chapter 6, question 22. Suffixes: `-S` model
answer; `-X` the wrong answer the text discusses; `-E` a statement that fails on purpose;
`-A` a setup step; other letters are further queries in the same answer.

## Getting started

1. Install PostgreSQL 16 or later (the book was tested on 19.0 and 16).
2. In psql: `CREATE DATABASE interview TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';`
3. From this folder: `psql -d interview -f setup.sql` (loads Kestrel, Bridgepoint and Northstar,
   and sets the database's time zone to UTC from the next connection).
4. In psql, `\pset null NULL` makes `NULL` visible, as in the book.

Run a file with `psql -d interview -f chapter-06/SBP-B03-C06-Q022-S.sql`. Files that change data
say so at the top; run `setup.sql` again afterward to start fresh. Chapter 8's files generate three
larger tables; drop them when you're done.

`mock-scoring-sheet.pdf` is a printable sheet for the mock interviews in Chapter 12.

`expected-results.json` holds what every file returned on PostgreSQL 19.0 (PGlite 0.6.1) and
PostgreSQL 16. `../tools/check_book03.py` re-runs them all against fresh copies of the data.

## Contents

| Chapter | File | What it is | Question |
|---|---|---|---|
| appendix-a | [SBP-B03-A-X001](appendix-a/SBP-B03-A-X001.sql) | additional query in the answer | a setup check |
| chapter-01 | [SBP-B03-C01-W01-A](chapter-01/SBP-B03-C01-W01-A.sql) | setup step of the answer | worked example |
| chapter-01 | [SBP-B03-C01-W01-B](chapter-01/SBP-B03-C01-W01-B.sql) | additional query in the answer | worked example |
| chapter-02 | [SBP-B03-C02-Q001-S](chapter-02/SBP-B03-C02-Q001-S.sql) | model answer | What one row means |
| chapter-02 | [SBP-B03-C02-Q003-S](chapter-02/SBP-B03-C02-Q003-S.sql) | a statement that fails on purpose (the book prints its error) | What a foreign key promises |
| chapter-02 | [SBP-B03-C02-Q005-S](chapter-02/SBP-B03-C02-Q005-S.sql) | model answer | DELETE, TRUNCATE and DROP |
| chapter-02 | [SBP-B03-C02-Q007-S](chapter-02/SBP-B03-C02-Q007-S.sql) | model answer | What a view is |
| chapter-02 | [SBP-B03-C02-Q008-S](chapter-02/SBP-B03-C02-Q008-S.sql) | a statement that fails on purpose (the book prints its error) | What each constraint prevents |
| chapter-02 | [SBP-B03-C02-Q009-S](chapter-02/SBP-B03-C02-Q009-S.sql) | model answer | Equals NULL |
| chapter-02 | [SBP-B03-C02-Q010-S](chapter-02/SBP-B03-C02-Q010-S.sql) | model answer | Members with no country |
| chapter-02 | [SBP-B03-C02-Q010-X](chapter-02/SBP-B03-C02-Q010-X.sql) | the wrong answer the text discusses | Members with no country |
| chapter-02 | [SBP-B03-C02-Q011-S](chapter-02/SBP-B03-C02-Q011-S.sql) | model answer | NULL, zero and the empty string |
| chapter-02 | [SBP-B03-C02-Q012-S](chapter-02/SBP-B03-C02-Q012-S.sql) | model answer | COUNT(*) and COUNT(salary) |
| chapter-02 | [SBP-B03-C02-Q013-S](chapter-02/SBP-B03-C02-Q013-S.sql) | model answer | NOT and a missing value |
| chapter-02 | [SBP-B03-C02-Q014-S](chapter-02/SBP-B03-C02-Q014-S.sql) | model answer | NOT IN with a NULL in the list |
| chapter-02 | [SBP-B03-C02-Q015-S](chapter-02/SBP-B03-C02-Q015-S.sql) | model answer | Three-valued logic in a sentence |
| chapter-02 | [SBP-B03-C02-Q016-S](chapter-02/SBP-B03-C02-Q016-S.sql) | model answer | A comparison that treats NULL as a value |
| chapter-02 | [SBP-B03-C02-Q016-X](chapter-02/SBP-B03-C02-Q016-X.sql) | the wrong answer the text discusses | A comparison that treats NULL as a value |
| chapter-02 | [SBP-B03-C02-Q017-S](chapter-02/SBP-B03-C02-Q017-S.sql) | model answer | CASE without ELSE |
| chapter-02 | [SBP-B03-C02-Q018-S](chapter-02/SBP-B03-C02-Q018-S.sql) | model answer | COALESCE for display, not for counting |
| chapter-02 | [SBP-B03-C02-Q018-X](chapter-02/SBP-B03-C02-Q018-X.sql) | the wrong answer the text discusses | COALESCE for display, not for counting |
| chapter-02 | [SBP-B03-C02-Q019-S](chapter-02/SBP-B03-C02-Q019-S.sql) | model answer | Aggregates over no rows |
| chapter-02 | [SBP-B03-C02-Q019-T](chapter-02/SBP-B03-C02-Q019-T.sql) | additional query in the answer | Aggregates over no rows |
| chapter-02 | [SBP-B03-C02-Q020-S](chapter-02/SBP-B03-C02-Q020-S.sql) | model answer | Two NULLs in a UNIQUE column |
| chapter-02 | [SBP-B03-C02-Q021-S](chapter-02/SBP-B03-C02-Q021-S.sql) | model answer | Grouping by a column with NULLs |
| chapter-02 | [SBP-B03-C02-Q023-S](chapter-02/SBP-B03-C02-Q023-S.sql) | a statement that fails on purpose (the book prints its error) | An alias in WHERE |
| chapter-02 | [SBP-B03-C02-Q024-S](chapter-02/SBP-B03-C02-Q024-S.sql) | model answer | WHERE versus HAVING |
| chapter-02 | [SBP-B03-C02-Q026-S](chapter-02/SBP-B03-C02-Q026-S.sql) | model answer | AND before OR |
| chapter-02 | [SBP-B03-C02-Q026-T](chapter-02/SBP-B03-C02-Q026-T.sql) | additional query in the answer | AND before OR |
| chapter-02 | [SBP-B03-C02-Q027-S](chapter-02/SBP-B03-C02-Q027-S.sql) | model answer | DISTINCT on two columns |
| chapter-02 | [SBP-B03-C02-Q027-T](chapter-02/SBP-B03-C02-Q027-T.sql) | additional query in the answer | DISTINCT on two columns |
| chapter-02 | [SBP-B03-C02-Q029-S](chapter-02/SBP-B03-C02-Q029-S.sql) | model answer | Does SQL return a set? |
| chapter-02 | [SBP-B03-C02-Q030-S](chapter-02/SBP-B03-C02-Q030-S.sql) | model answer | Distinct countries, counted two ways |
| chapter-02 | [SBP-B03-C02-Q031-S](chapter-02/SBP-B03-C02-Q031-S.sql) | model answer | Integer division |
| chapter-02 | [SBP-B03-C02-Q032-S](chapter-02/SBP-B03-C02-Q032-S.sql) | model answer | CHAR, VARCHAR and TEXT |
| chapter-02 | [SBP-B03-C02-Q033-S](chapter-02/SBP-B03-C02-Q033-S.sql) | model answer | UNION and UNION ALL |
| chapter-02 | [SBP-B03-C02-Q034-S](chapter-02/SBP-B03-C02-Q034-S.sql) | model answer | Find an email whatever its case |
| chapter-02 | [SBP-B03-C02-Q035-S](chapter-02/SBP-B03-C02-Q035-S.sql) | model answer | BETWEEN on timestamps |
| chapter-02 | [SBP-B03-C02-Q036-S](chapter-02/SBP-B03-C02-Q036-S.sql) | model answer | Where NULLs sort |
| chapter-02 | [SBP-B03-C02-Q036-T](chapter-02/SBP-B03-C02-Q036-T.sql) | additional query in the answer | Where NULLs sort |
| chapter-02 | [SBP-B03-C02-Q037-S](chapter-02/SBP-B03-C02-Q037-S.sql) | model answer | A timestamp compared to a date |
| chapter-02 | [SBP-B03-C02-Q037-T](chapter-02/SBP-B03-C02-Q037-T.sql) | additional query in the answer | A timestamp compared to a date |
| chapter-02 | [SBP-B03-C02-Q038-S](chapter-02/SBP-B03-C02-Q038-S.sql) | model answer | Signup date in the member's time zone |
| chapter-02 | [SBP-B03-C02-Q039-S](chapter-02/SBP-B03-C02-Q039-S.sql) | model answer | Capital letters sort first |
| chapter-02 | [SBP-B03-C02-Q040-S](chapter-02/SBP-B03-C02-Q040-S.sql) | model answer | Money in floating point |
| chapter-03 | [SBP-B03-C03-Q002-S](chapter-03/SBP-B03-C03-Q002-S.sql) | model answer | Staff with their team names |
| chapter-03 | [SBP-B03-C03-Q002-X](chapter-03/SBP-B03-C03-Q002-X.sql) | the wrong answer the text discusses | Staff with their team names |
| chapter-03 | [SBP-B03-C03-Q003-S](chapter-03/SBP-B03-C03-Q003-S.sql) | model answer | How many rows from a LEFT JOIN |
| chapter-03 | [SBP-B03-C03-Q004-S](chapter-03/SBP-B03-C03-Q004-S.sql) | model answer | Members who never logged in |
| chapter-03 | [SBP-B03-C03-Q005-S](chapter-03/SBP-B03-C03-Q005-S.sql) | model answer | Each person and their manager |
| chapter-03 | [SBP-B03-C03-Q007-S](chapter-03/SBP-B03-C03-Q007-S.sql) | model answer | Joining on a key that repeats |
| chapter-03 | [SBP-B03-C03-Q009-S](chapter-03/SBP-B03-C03-Q009-S.sql) | model answer | A WHERE that undoes the LEFT JOIN |
| chapter-03 | [SBP-B03-C03-Q009-T](chapter-03/SBP-B03-C03-Q009-T.sql) | additional query in the answer | A WHERE that undoes the LEFT JOIN |
| chapter-03 | [SBP-B03-C03-Q010-S](chapter-03/SBP-B03-C03-Q010-S.sql) | model answer | Current headcount for every team |
| chapter-03 | [SBP-B03-C03-Q011-S](chapter-03/SBP-B03-C03-Q011-S.sql) | model answer | Anti-join three ways |
| chapter-03 | [SBP-B03-C03-Q011-T](chapter-03/SBP-B03-C03-Q011-T.sql) | additional query in the answer | Anti-join three ways |
| chapter-03 | [SBP-B03-C03-Q012-S](chapter-03/SBP-B03-C03-Q012-S.sql) | model answer | COUNT(*) after a LEFT JOIN |
| chapter-03 | [SBP-B03-C03-Q013-S](chapter-03/SBP-B03-C03-Q013-S.sql) | model answer | FULL JOIN of two challenges |
| chapter-03 | [SBP-B03-C03-Q014-S](chapter-03/SBP-B03-C03-Q014-S.sql) | model answer | Members with an active subscription on a date |
| chapter-03 | [SBP-B03-C03-Q016-S](chapter-03/SBP-B03-C03-Q016-S.sql) | model answer | A price summed after a join |
| chapter-03 | [SBP-B03-C03-Q017-S](chapter-03/SBP-B03-C03-Q017-S.sql) | model answer | Payments and workout minutes per member |
| chapter-03 | [SBP-B03-C03-Q017-X](chapter-03/SBP-B03-C03-Q017-X.sql) | the wrong answer the text discusses | Payments and workout minutes per member |
| chapter-03 | [SBP-B03-C03-Q018-S](chapter-03/SBP-B03-C03-Q018-S.sql) | model answer | Two LEFT JOINs to the same parent |
| chapter-03 | [SBP-B03-C03-Q019-S](chapter-03/SBP-B03-C03-Q019-S.sql) | model answer | Friendships counted twice |
| chapter-03 | [SBP-B03-C03-Q020-S](chapter-03/SBP-B03-C03-Q020-S.sql) | model answer | Teammates on the same salary |
| chapter-03 | [SBP-B03-C03-Q021-S](chapter-03/SBP-B03-C03-Q021-S.sql) | model answer | Who referred whom |
| chapter-03 | [SBP-B03-C03-Q022-S](chapter-03/SBP-B03-C03-Q022-S.sql) | model answer | Workouts during a challenge |
| chapter-03 | [SBP-B03-C03-Q023-S](chapter-03/SBP-B03-C03-Q023-S.sql) | model answer | Earns more than their manager |
| chapter-03 | [SBP-B03-C03-Q024-S](chapter-03/SBP-B03-C03-Q024-S.sql) | model answer | Friend count, both directions |
| chapter-03 | [SBP-B03-C03-Q025-S](chapter-03/SBP-B03-C03-Q025-S.sql) | model answer | Daily logins with zero days |
| chapter-03 | [SBP-B03-C03-Q026-S](chapter-03/SBP-B03-C03-Q026-S.sql) | model answer | Mutual friends |
| chapter-03 | [SBP-B03-C03-Q027-S](chapter-03/SBP-B03-C03-Q027-S.sql) | model answer | Your manager's manager |
| chapter-03 | [SBP-B03-C03-Q029-S](chapter-03/SBP-B03-C03-Q029-S.sql) | model answer | An OR inside ON |
| chapter-03 | [SBP-B03-C03-Q030-S](chapter-03/SBP-B03-C03-Q030-S.sql) | model answer | Sales reps with leads but no deals |
| chapter-03 | [SBP-B03-C03-Q031-S](chapter-03/SBP-B03-C03-Q031-S.sql) | model answer | Paid but never worked out |
| chapter-03 | [SBP-B03-C03-Q032-S](chapter-03/SBP-B03-C03-Q032-S.sql) | model answer | An inner join after a left join |
| chapter-03 | [SBP-B03-C03-Q033-S](chapter-03/SBP-B03-C03-Q033-S.sql) | model answer | Charges outside their subscription's dates |
| chapter-03 | [SBP-B03-C03-Q034-S](chapter-03/SBP-B03-C03-Q034-S.sql) | model answer | Members in every March challenge |
| chapter-03 | [SBP-B03-C03-Q034-T](chapter-03/SBP-B03-C03-Q034-T.sql) | additional query in the answer | Members in every March challenge |
| chapter-03 | [SBP-B03-C03-Q035-S](chapter-03/SBP-B03-C03-Q035-S.sql) | model answer | One row per member from four sources |
| chapter-04 | [SBP-B03-C04-Q001-S](chapter-04/SBP-B03-C04-Q001-S.sql) | model answer | Workouts per activity |
| chapter-04 | [SBP-B03-C04-Q002-S](chapter-04/SBP-B03-C04-Q002-S.sql) | model answer | Average calories with missing values |
| chapter-04 | [SBP-B03-C04-Q003-S](chapter-04/SBP-B03-C04-Q003-S.sql) | model answer | Money we actually collected |
| chapter-04 | [SBP-B03-C04-Q004-S](chapter-04/SBP-B03-C04-Q004-S.sql) | a statement that fails on purpose (the book prints its error) | The GROUP BY rule |
| chapter-04 | [SBP-B03-C04-Q005-S](chapter-04/SBP-B03-C04-Q005-S.sql) | model answer | Logins or members who logged in |
| chapter-04 | [SBP-B03-C04-Q006-S](chapter-04/SBP-B03-C04-Q006-S.sql) | model answer | Team headcount and average pay |
| chapter-04 | [SBP-B03-C04-Q007-S](chapter-04/SBP-B03-C04-Q007-S.sql) | model answer | Longest workout per activity |
| chapter-04 | [SBP-B03-C04-Q008-S](chapter-04/SBP-B03-C04-Q008-S.sql) | model answer | Members with five or more logins |
| chapter-04 | [SBP-B03-C04-Q009-S](chapter-04/SBP-B03-C04-Q009-S.sql) | model answer | Charges by outcome, one row per month |
| chapter-04 | [SBP-B03-C04-Q010-S](chapter-04/SBP-B03-C04-Q010-S.sql) | model answer | Net revenue by month |
| chapter-04 | [SBP-B03-C04-Q012-S](chapter-04/SBP-B03-C04-Q012-S.sql) | model answer | Logins by weekday |
| chapter-04 | [SBP-B03-C04-Q013-S](chapter-04/SBP-B03-C04-Q013-S.sql) | model answer | Share of members who ever subscribed |
| chapter-04 | [SBP-B03-C04-Q014-S](chapter-04/SBP-B03-C04-Q014-S.sql) | model answer | An average of averages |
| chapter-04 | [SBP-B03-C04-Q015-S](chapter-04/SBP-B03-C04-Q015-S.sql) | model answer | Average paid per paying member |
| chapter-04 | [SBP-B03-C04-Q016-S](chapter-04/SBP-B03-C04-Q016-S.sql) | model answer | Median workout length |
| chapter-04 | [SBP-B03-C04-Q017-S](chapter-04/SBP-B03-C04-Q017-S.sql) | model answer | Weekly active members |
| chapter-04 | [SBP-B03-C04-Q018-S](chapter-04/SBP-B03-C04-Q018-S.sql) | model answer | Each member's activities as one string |
| chapter-04 | [SBP-B03-C04-Q019-S](chapter-04/SBP-B03-C04-Q019-S.sql) | model answer | Emails that collide ignoring case |
| chapter-04 | [SBP-B03-C04-Q020-S](chapter-04/SBP-B03-C04-Q020-S.sql) | model answer | Grouping by name |
| chapter-04 | [SBP-B03-C04-Q021-S](chapter-04/SBP-B03-C04-Q021-S.sql) | model answer | Monthly recurring revenue on a date |
| chapter-04 | [SBP-B03-C04-Q022-S](chapter-04/SBP-B03-C04-Q022-S.sql) | model answer | Share of collected cash by plan |
| chapter-04 | [SBP-B03-C04-Q023-S](chapter-04/SBP-B03-C04-Q023-S.sql) | model answer | A conversion rate of zero |
| chapter-04 | [SBP-B03-C04-Q024-S](chapter-04/SBP-B03-C04-Q024-S.sql) | model answer | Failed-charge rate by month |
| chapter-04 | [SBP-B03-C04-Q025-S](chapter-04/SBP-B03-C04-Q025-S.sql) | model answer | Subtotals and a grand total |
| chapter-04 | [SBP-B03-C04-Q026-S](chapter-04/SBP-B03-C04-Q026-S.sql) | model answer | Time from signup to first workout |
| chapter-04 | [SBP-B03-C04-Q027-S](chapter-04/SBP-B03-C04-Q027-S.sql) | model answer | Each member's most common activity |
| chapter-04 | [SBP-B03-C04-Q028-S](chapter-04/SBP-B03-C04-Q028-S.sql) | model answer | Average workouts per member |
| chapter-04 | [SBP-B03-C04-Q029-S](chapter-04/SBP-B03-C04-Q029-S.sql) | model answer | Average revenue per user: which user? |
| chapter-04 | [SBP-B03-C04-Q030-S](chapter-04/SBP-B03-C04-Q030-S.sql) | model answer | A pricing funnel in one pass |
| chapter-05 | [SBP-B03-C05-Q002-S](chapter-05/SBP-B03-C05-Q002-S.sql) | model answer | Paid above the company average |
| chapter-05 | [SBP-B03-C05-Q003-S](chapter-05/SBP-B03-C05-Q003-S.sql) | model answer | Members with at least one workout |
| chapter-05 | [SBP-B03-C05-Q004-S](chapter-05/SBP-B03-C05-Q004-S.sql) | a statement that fails on purpose (the book prints its error) | A scalar subquery with two rows |
| chapter-05 | [SBP-B03-C05-Q005-S](chapter-05/SBP-B03-C05-Q005-S.sql) | model answer | Name a step with a CTE |
| chapter-05 | [SBP-B03-C05-Q007-S](chapter-05/SBP-B03-C05-Q007-S.sql) | model answer | NOT IN against a column with NULLs |
| chapter-05 | [SBP-B03-C05-Q008-S](chapter-05/SBP-B03-C05-Q008-S.sql) | model answer | Never referred anyone, written safely |
| chapter-05 | [SBP-B03-C05-Q008-T](chapter-05/SBP-B03-C05-Q008-T.sql) | additional query in the answer | Never referred anyone, written safely |
| chapter-05 | [SBP-B03-C05-Q009-S](chapter-05/SBP-B03-C05-Q009-S.sql) | model answer | Each member's latest login |
| chapter-05 | [SBP-B03-C05-Q010-S](chapter-05/SBP-B03-C05-Q010-S.sql) | model answer | Paid above their team's average |
| chapter-05 | [SBP-B03-C05-Q011-S](chapter-05/SBP-B03-C05-Q011-S.sql) | model answer | Second-highest salary without window functions |
| chapter-05 | [SBP-B03-C05-Q012-S](chapter-05/SBP-B03-C05-Q012-S.sql) | model answer | Entered both challenges |
| chapter-05 | [SBP-B03-C05-Q013-S](chapter-05/SBP-B03-C05-Q013-S.sql) | model answer | Finished every challenge they entered |
| chapter-05 | [SBP-B03-C05-Q013-X](chapter-05/SBP-B03-C05-Q013-X.sql) | the wrong answer the text discusses | Finished every challenge they entered |
| chapter-05 | [SBP-B03-C05-Q015-S](chapter-05/SBP-B03-C05-Q015-S.sql) | model answer | Viewed pricing, never subscribed |
| chapter-05 | [SBP-B03-C05-Q016-S](chapter-05/SBP-B03-C05-Q016-S.sql) | model answer | EXCEPT and EXCEPT ALL |
| chapter-05 | [SBP-B03-C05-Q017-S](chapter-05/SBP-B03-C05-Q017-S.sql) | model answer | Each member's best week |
| chapter-05 | [SBP-B03-C05-Q018-S](chapter-05/SBP-B03-C05-Q018-S.sql) | model answer | Most frequent activity, ties included |
| chapter-05 | [SBP-B03-C05-Q019-S](chapter-05/SBP-B03-C05-Q019-S.sql) | model answer | The whole org chart with depth |
| chapter-05 | [SBP-B03-C05-Q020-S](chapter-05/SBP-B03-C05-Q020-S.sql) | model answer | A referral chain to the root |
| chapter-05 | [SBP-B03-C05-Q021-S](chapter-05/SBP-B03-C05-Q021-S.sql) | model answer | A calendar two ways |
| chapter-05 | [SBP-B03-C05-Q021-T](chapter-05/SBP-B03-C05-Q021-T.sql) | additional query in the answer | A calendar two ways |
| chapter-05 | [SBP-B03-C05-Q022-S](chapter-05/SBP-B03-C05-Q022-S.sql) | model answer | A correlated subquery that finds nothing |
| chapter-05 | [SBP-B03-C05-Q023-S](chapter-05/SBP-B03-C05-Q023-S.sql) | model answer | Members who only run |
| chapter-05 | [SBP-B03-C05-Q024-S](chapter-05/SBP-B03-C05-Q024-S.sql) | model answer | Gaps between a member's subscriptions |
| chapter-05 | [SBP-B03-C05-Q025-S](chapter-05/SBP-B03-C05-Q025-S.sql) | a statement that fails on purpose (the book prints its error) | A CTE that disappeared |
| chapter-05 | [SBP-B03-C05-Q026-S](chapter-05/SBP-B03-C05-Q026-S.sql) | model answer | Delete duplicates, keep the earliest |
| chapter-05 | [SBP-B03-C05-Q027-S](chapter-05/SBP-B03-C05-Q027-S.sql) | model answer | Two most recent logins per member |
| chapter-05 | [SBP-B03-C05-Q028-S](chapter-05/SBP-B03-C05-Q028-S.sql) | model answer | Paid more than their referrer |
| chapter-05 | [SBP-B03-C05-Q029-S](chapter-05/SBP-B03-C05-Q029-S.sql) | model answer | Salary cost of each manager's organization |
| chapter-05 | [SBP-B03-C05-Q030-S](chapter-05/SBP-B03-C05-Q030-S.sql) | model answer | Three correct answers: defend one |
| chapter-06 | [SBP-B03-C06-Q001-S](chapter-06/SBP-B03-C06-Q001-S.sql) | model answer | Window function or GROUP BY |
| chapter-06 | [SBP-B03-C06-Q002-S](chapter-06/SBP-B03-C06-Q002-S.sql) | model answer | Three ranking functions, one tie |
| chapter-06 | [SBP-B03-C06-Q003-S](chapter-06/SBP-B03-C06-Q003-S.sql) | model answer | Running total of net cash |
| chapter-06 | [SBP-B03-C06-Q004-S](chapter-06/SBP-B03-C06-Q004-S.sql) | model answer | Share of team payroll |
| chapter-06 | [SBP-B03-C06-Q005-S](chapter-06/SBP-B03-C06-Q005-S.sql) | model answer | Second-highest salary in each team |
| chapter-06 | [SBP-B03-C06-Q005-X](chapter-06/SBP-B03-C06-Q005-X.sql) | the wrong answer the text discusses | Second-highest salary in each team |
| chapter-06 | [SBP-B03-C06-Q006-S](chapter-06/SBP-B03-C06-Q006-S.sql) | model answer | Two longest workouts per activity |
| chapter-06 | [SBP-B03-C06-Q006-T](chapter-06/SBP-B03-C06-Q006-T.sql) | additional query in the answer | Two longest workouts per activity |
| chapter-06 | [SBP-B03-C06-Q007-S](chapter-06/SBP-B03-C06-Q007-S.sql) | model answer | The report that changes its mind |
| chapter-06 | [SBP-B03-C06-Q008-E](chapter-06/SBP-B03-C06-Q008-E.sql) | a statement that fails on purpose (the book prints its error) | A window function in WHERE |
| chapter-06 | [SBP-B03-C06-Q008-S](chapter-06/SBP-B03-C06-Q008-S.sql) | model answer | A window function in WHERE |
| chapter-06 | [SBP-B03-C06-Q009-S](chapter-06/SBP-B03-C06-Q009-S.sql) | model answer | Deduplicate and keep the latest |
| chapter-06 | [SBP-B03-C06-Q009-T](chapter-06/SBP-B03-C06-Q009-T.sql) | additional query in the answer | Deduplicate and keep the latest |
| chapter-06 | [SBP-B03-C06-Q010-S](chapter-06/SBP-B03-C06-Q010-S.sql) | model answer | Favorite activity, ties broken by recency |
| chapter-06 | [SBP-B03-C06-Q011-S](chapter-06/SBP-B03-C06-Q011-S.sql) | model answer | Leaderboard with my rank |
| chapter-06 | [SBP-B03-C06-Q012-S](chapter-06/SBP-B03-C06-Q012-S.sql) | model answer | Running total with a tie on the date |
| chapter-06 | [SBP-B03-C06-Q012-T](chapter-06/SBP-B03-C06-Q012-T.sql) | additional query in the answer | Running total with a tie on the date |
| chapter-06 | [SBP-B03-C06-Q013-S](chapter-06/SBP-B03-C06-Q013-S.sql) | model answer | LAST_VALUE that isn't last |
| chapter-06 | [SBP-B03-C06-Q013-T](chapter-06/SBP-B03-C06-Q013-T.sql) | additional query in the answer | LAST_VALUE that isn't last |
| chapter-06 | [SBP-B03-C06-Q014-S](chapter-06/SBP-B03-C06-Q014-S.sql) | model answer | A three-day moving average with gaps |
| chapter-06 | [SBP-B03-C06-Q014-X](chapter-06/SBP-B03-C06-Q014-X.sql) | the wrong answer the text discusses | A three-day moving average with gaps |
| chapter-06 | [SBP-B03-C06-Q015-E](chapter-06/SBP-B03-C06-Q015-E.sql) | a statement that fails on purpose (the book prints its error) | Running count of distinct members |
| chapter-06 | [SBP-B03-C06-Q015-S](chapter-06/SBP-B03-C06-Q015-S.sql) | model answer | Running count of distinct members |
| chapter-06 | [SBP-B03-C06-Q016-S](chapter-06/SBP-B03-C06-Q016-S.sql) | model answer | NTILE and tied values |
| chapter-06 | [SBP-B03-C06-Q017-S](chapter-06/SBP-B03-C06-Q017-S.sql) | model answer | Day-over-day revenue with quiet days |
| chapter-06 | [SBP-B03-C06-Q017-X](chapter-06/SBP-B03-C06-Q017-X.sql) | the wrong answer the text discusses | Day-over-day revenue with quiet days |
| chapter-06 | [SBP-B03-C06-Q018-S](chapter-06/SBP-B03-C06-Q018-S.sql) | model answer | Longest break between workouts |
| chapter-06 | [SBP-B03-C06-Q019-S](chapter-06/SBP-B03-C06-Q019-S.sql) | model answer | Month-over-month growth |
| chapter-06 | [SBP-B03-C06-Q020-S](chapter-06/SBP-B03-C06-Q020-S.sql) | model answer | Three improvements in a row |
| chapter-06 | [SBP-B03-C06-Q021-S](chapter-06/SBP-B03-C06-Q021-S.sql) | model answer | Overlapping subscriptions |
| chapter-06 | [SBP-B03-C06-Q022-S](chapter-06/SBP-B03-C06-Q022-S.sql) | model answer | Login streaks |
| chapter-06 | [SBP-B03-C06-Q023-S](chapter-06/SBP-B03-C06-Q023-S.sql) | model answer | Each member's longest streak |
| chapter-06 | [SBP-B03-C06-Q024-S](chapter-06/SBP-B03-C06-Q024-S.sql) | model answer | Merge subscriptions into coverage periods |
| chapter-06 | [SBP-B03-C06-Q025-S](chapter-06/SBP-B03-C06-Q025-S.sql) | model answer | Sessions from raw events |
| chapter-06 | [SBP-B03-C06-Q025-T](chapter-06/SBP-B03-C06-Q025-T.sql) | additional query in the answer | Sessions from raw events |
| chapter-07 | [SBP-B03-C07-Q002-S](chapter-07/SBP-B03-C07-Q002-S.sql) | model answer | Tags in a comma-separated column |
| chapter-07 | [SBP-B03-C07-Q003-S](chapter-07/SBP-B03-C07-Q003-S.sql) | model answer | Members and challenges |
| chapter-07 | [SBP-B03-C07-Q004-S](chapter-07/SBP-B03-C07-Q004-S.sql) | model answer | Types for money and time |
| chapter-07 | [SBP-B03-C07-Q005-E](chapter-07/SBP-B03-C07-Q005-E.sql) | a statement that fails on purpose (the book prints its error) | Which inserts get past the CHECKs |
| chapter-07 | [SBP-B03-C07-Q005-S](chapter-07/SBP-B03-C07-Q005-S.sql) | model answer | Which inserts get past the CHECKs |
| chapter-07 | [SBP-B03-C07-Q006-E](chapter-07/SBP-B03-C07-Q006-E.sql) | a statement that fails on purpose (the book prints its error) | Joining the same challenge twice |
| chapter-07 | [SBP-B03-C07-Q006-S](chapter-07/SBP-B03-C07-Q006-S.sql) | model answer | Joining the same challenge twice |
| chapter-07 | [SBP-B03-C07-Q007-S](chapter-07/SBP-B03-C07-Q007-S.sql) | model answer | What a NULL foreign key means |
| chapter-07 | [SBP-B03-C07-Q009-S](chapter-07/SBP-B03-C07-Q009-S.sql) | model answer | Deleting a member |
| chapter-07 | [SBP-B03-C07-Q009-E](chapter-07/SBP-B03-C07-Q009-E.sql) | a statement that fails on purpose (the book prints its error) | Deleting a member |
| chapter-07 | [SBP-B03-C07-Q010-A](chapter-07/SBP-B03-C07-Q010-A.sql) | setup step of the answer | Only one open subscription per member |
| chapter-07 | [SBP-B03-C07-Q010-E](chapter-07/SBP-B03-C07-Q010-E.sql) | a statement that fails on purpose (the book prints its error) | Only one open subscription per member |
| chapter-07 | [SBP-B03-C07-Q011-E](chapter-07/SBP-B03-C07-Q011-E.sql) | a statement that fails on purpose (the book prints its error) | A unique email index that won't build |
| chapter-07 | [SBP-B03-C07-Q011-S](chapter-07/SBP-B03-C07-Q011-S.sql) | model answer | A unique email index that won't build |
| chapter-07 | [SBP-B03-C07-Q013-S](chapter-07/SBP-B03-C07-Q013-S.sql) | model answer | A shop schema from one paragraph |
| chapter-07 | [SBP-B03-C07-Q016-A](chapter-07/SBP-B03-C07-Q016-A.sql) | setup step of the answer | Modeling friendships |
| chapter-07 | [SBP-B03-C07-Q016-E](chapter-07/SBP-B03-C07-Q016-E.sql) | a statement that fails on purpose (the book prints its error) | Modeling friendships |
| chapter-07 | [SBP-B03-C07-Q020-S](chapter-07/SBP-B03-C07-Q020-S.sql) | model answer | Which team was she on that day |
| chapter-07 | [SBP-B03-C07-Q024-S](chapter-07/SBP-B03-C07-Q024-S.sql) | model answer | Billing with mid-cycle upgrades |
| chapter-07 | [SBP-B03-C07-Q025-S](chapter-07/SBP-B03-C07-Q025-S.sql) | model answer | Changing a column on a busy table |
| chapter-08 | [SBP-B03-C08-BIG](chapter-08/SBP-B03-C08-BIG.sql) | setup step of the answer | worked example |
| chapter-08 | [SBP-B03-C08-Q006-S](chapter-08/SBP-B03-C08-Q006-S.sql) | model answer | Case-insensitive email lookup |
| chapter-08 | [SBP-B03-C08-Q009-S](chapter-08/SBP-B03-C08-Q009-S.sql) | model answer | A date filter that skips the index |
| chapter-08 | [SBP-B03-C08-Q011-S](chapter-08/SBP-B03-C08-Q011-S.sql) | model answer | The planner ignored my index |
| chapter-08 | [SBP-B03-C08-Q012-S](chapter-08/SBP-B03-C08-Q012-S.sql) | model answer | A partial index for failed charges |
| chapter-08 | [SBP-B03-C08-Q013-S](chapter-08/SBP-B03-C08-Q013-S.sql) | model answer | The dashboard got slow |
| chapter-09 | [SBP-B03-C09-Q002-A](chapter-09/SBP-B03-C09-Q002-A.sql) | setup step of the answer | Undo with ROLLBACK |
| chapter-09 | [SBP-B03-C09-Q002-S](chapter-09/SBP-B03-C09-Q002-S.sql) | model answer | Undo with ROLLBACK |
| chapter-09 | [SBP-B03-C09-Q004-S](chapter-09/SBP-B03-C09-Q004-S.sql) | model answer | The lost update |
| chapter-09 | [SBP-B03-C09-Q005-S](chapter-09/SBP-B03-C09-Q005-S.sql) | model answer | A job queue with SKIP LOCKED |
| chapter-09 | [SBP-B03-C09-Q007-S](chapter-09/SBP-B03-C09-Q007-S.sql) | model answer | Savepoints |
| chapter-09 | [SBP-B03-C09-Q009-S](chapter-09/SBP-B03-C09-Q009-S.sql) | model answer | A transfer that can't overdraw |
| chapter-09 | [SBP-B03-C09-Q009-E](chapter-09/SBP-B03-C09-Q009-E.sql) | a statement that fails on purpose (the book prints its error) | A transfer that can't overdraw |
| chapter-09 | [SBP-B03-C09-Q012-S](chapter-09/SBP-B03-C09-Q012-S.sql) | model answer | The last spot in a class |
| chapter-10 | [SBP-B03-C10-COVER](chapter-10/SBP-B03-C10-COVER.sql) | additional query in the answer | worked example |
| chapter-10 | [SBP-B03-C10-Q001-S](chapter-10/SBP-B03-C10-Q001-S.sql) | model answer | Daily and weekly actives |
| chapter-10 | [SBP-B03-C10-Q002-S](chapter-10/SBP-B03-C10-Q002-S.sql) | model answer | Did February's signups stick around |
| chapter-10 | [SBP-B03-C10-Q003-S](chapter-10/SBP-B03-C10-Q003-S.sql) | model answer | Who counts as a power user |
| chapter-10 | [SBP-B03-C10-Q004-S](chapter-10/SBP-B03-C10-Q004-S.sql) | model answer | Paying but not showing up |
| chapter-10 | [SBP-B03-C10-Q005-S](chapter-10/SBP-B03-C10-Q005-S.sql) | model answer | Challenge completion rates |
| chapter-10 | [SBP-B03-C10-Q006-S](chapter-10/SBP-B03-C10-Q006-S.sql) | model answer | Did the challenge make people less active |
| chapter-10 | [SBP-B03-C10-Q007-S](chapter-10/SBP-B03-C10-Q007-S.sql) | model answer | Is the friends feature working |
| chapter-10 | [SBP-B03-C10-Q008-S](chapter-10/SBP-B03-C10-Q008-S.sql) | model answer | Trial to paid within a week |
| chapter-10 | [SBP-B03-C10-Q009-S](chapter-10/SBP-B03-C10-Q009-S.sql) | model answer | Do referred members subscribe more |
| chapter-10 | [SBP-B03-C10-Q010-T](chapter-10/SBP-B03-C10-Q010-T.sql) | additional query in the answer | Reading the pricing experiment |
| chapter-10 | [SBP-B03-C10-Q010-S](chapter-10/SBP-B03-C10-Q010-S.sql) | model answer | Reading the pricing experiment |
| chapter-10 | [SBP-B03-C10-Q011-S](chapter-10/SBP-B03-C10-Q011-S.sql) | model answer | Refund rate |
| chapter-10 | [SBP-B03-C10-Q012-S](chapter-10/SBP-B03-C10-Q012-S.sql) | model answer | Revenue by country |
| chapter-10 | [SBP-B03-C10-Q013-S](chapter-10/SBP-B03-C10-Q013-S.sql) | model answer | Recovering failed payments |
| chapter-10 | [SBP-B03-C10-Q014-S](chapter-10/SBP-B03-C10-Q014-S.sql) | model answer | Paying members on each day |
| chapter-10 | [SBP-B03-C10-Q015-S](chapter-10/SBP-B03-C10-Q015-S.sql) | model answer | March churn |
| chapter-10 | [SBP-B03-C10-Q016-S](chapter-10/SBP-B03-C10-Q016-S.sql) | model answer | Members who came back |
| chapter-10 | [SBP-B03-C10-Q017-S](chapter-10/SBP-B03-C10-Q017-S.sql) | model answer | Explain the change in MRR |
| chapter-10 | [SBP-B03-C10-Q018-S](chapter-10/SBP-B03-C10-Q018-S.sql) | model answer | How many members do we have |
| chapter-10 | [SBP-B03-C10-Q019-S](chapter-10/SBP-B03-C10-Q019-S.sql) | model answer | Revenue by signup cohort |
| chapter-10 | [SBP-B03-C10-Q020-S](chapter-10/SBP-B03-C10-Q020-S.sql) | model answer | Specify the weekly report |
| chapter-11 | [SBP-B03-C11-Q001-S](chapter-11/SBP-B03-C11-Q001-S.sql) | model answer | Five recent logins |
| chapter-11 | [SBP-B03-C11-Q002-S](chapter-11/SBP-B03-C11-Q002-S.sql) | model answer | A conversion rate of zero |
| chapter-11 | [SBP-B03-C11-Q003-S](chapter-11/SBP-B03-C11-Q003-S.sql) | model answer | Support can't find Quinn |
| chapter-11 | [SBP-B03-C11-Q004-S](chapter-11/SBP-B03-C11-Q004-S.sql) | model answer | The first week is missing logins |
| chapter-11 | [SBP-B03-C11-Q005-S](chapter-11/SBP-B03-C11-Q005-S.sql) | model answer | Everyone has at least one workout |
| chapter-11 | [SBP-B03-C11-Q006-S](chapter-11/SBP-B03-C11-Q006-S.sql) | model answer | Members vanished from the report |
| chapter-11 | [SBP-B03-C11-Q007-S](chapter-11/SBP-B03-C11-Q007-S.sql) | model answer | Nobody manages nobody |
| chapter-11 | [SBP-B03-C11-Q008-S](chapter-11/SBP-B03-C11-Q008-S.sql) | model answer | A March filter that lets January in |
| chapter-11 | [SBP-B03-C11-Q009-S](chapter-11/SBP-B03-C11-Q009-S.sql) | model answer | Ava paid twelve dollars? |
| chapter-11 | [SBP-B03-C11-Q010-S](chapter-11/SBP-B03-C11-Q010-S.sql) | model answer | An empty report |
| chapter-11 | [SBP-B03-C11-Q011-S](chapter-11/SBP-B03-C11-Q011-S.sql) | model answer | The average price dropped after a join |
| chapter-11 | [SBP-B03-C11-Q012-S](chapter-11/SBP-B03-C11-Q012-S.sql) | model answer | The Lagos team's signup count |
| chapter-11 | [SBP-B03-C11-Q013-S](chapter-11/SBP-B03-C11-Q013-S.sql) | model answer | Average daily revenue looks great |
| chapter-11 | [SBP-B03-C11-Q014-T](chapter-11/SBP-B03-C11-Q014-T.sql) | additional query in the answer | An UPDATE that touched everything |
| chapter-11 | [SBP-B03-C11-Q014-S](chapter-11/SBP-B03-C11-Q014-S.sql) | model answer | An UPDATE that touched everything |
| chapter-11 | [SBP-B03-C11-Q015-S](chapter-11/SBP-B03-C11-Q015-S.sql) | model answer | No long workouts at all |
| chapter-11 | [SBP-B03-C11-Q016-S](chapter-11/SBP-B03-C11-Q016-S.sql) | model answer | March's first week starts in February |
| chapter-11 | [SBP-B03-C11-Q017-S](chapter-11/SBP-B03-C11-Q017-S.sql) | model answer | An MRR of 714 |
| chapter-11 | [SBP-B03-C11-Q018-S](chapter-11/SBP-B03-C11-Q018-S.sql) | model answer | The experiment dashboard |
| chapter-11 | [SBP-B03-C11-Q019-S](chapter-11/SBP-B03-C11-Q019-S.sql) | model answer | The daily revenue chart |
| chapter-11 | [SBP-B03-C11-Q020-S](chapter-11/SBP-B03-C11-Q020-S.sql) | model answer | The Yoga Week leaderboard |
