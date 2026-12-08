# Book 02 · SQL Problem Solving Workbook — companion files

Every query in the book is here as its own file, named by its stable ID.
`SBP-B02-C08-E016-S` is the solution to book 2, chapter 8, problem 16. Chapter 11's problems
are detective cases, numbered `D001` to `D030`. Suffixes: `-S` solution; `-X` or `-W` the query
given in the problem (often wrong on purpose); other letters are extra solution steps or the
verification queries behind numbers quoted in the text.

## Getting started

1. Install PostgreSQL 16 or later (the book was tested on 19.0 and 16).
2. In psql: `CREATE DATABASE workbook TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';`
3. From this folder: `psql -d workbook -f setup.sql` (loads Northstar, Bridgepoint and PeopleWorks
   and sets the time zone to UTC).
4. In psql, `\pset null NULL` makes `NULL` visible, as in the book.

Run a file with `psql -d workbook -f chapter-08/SBP-B02-C08-E016-S.sql`. Chapter 10's files
change data; run `setup.sql` again afterward to start fresh.

`expected-results.json` holds what every file returned on PostgreSQL 19.0 (PGlite 0.6.1) and
PostgreSQL 16. `../tools/check_book02.py` re-runs them all against fresh copies of the data.

## Contents

| Chapter | File | What it is | Problem |
|---|---|---|---|
| appendix-a | [SBP-B02-A-X001](appendix-a/SBP-B02-A-X001.sql) | additional step of the solution | a setup check |
| chapter-01 | [SBP-B02-C01-E001-S](chapter-01/SBP-B02-C01-E001-S.sql) | solution | Leads nobody has touched |
| chapter-01 | [SBP-B02-C01-E002-S](chapter-01/SBP-B02-C01-E002-S.sql) | solution | Leads without an owner |
| chapter-01 | [SBP-B02-C01-E003-S](chapter-01/SBP-B02-C01-E003-S.sql) | solution | Accounts outside the United States |
| chapter-01 | [SBP-B02-C01-E004-S](chapter-01/SBP-B02-C01-E004-S.sql) | solution | Scores of 80 and up |
| chapter-01 | [SBP-B02-C01-E005-S](chapter-01/SBP-B02-C01-E005-S.sql) | solution | Leads that were never scored |
| chapter-01 | [SBP-B02-C01-E006-S](chapter-01/SBP-B02-C01-E006-S.sql) | solution | Industries in the account list |
| chapter-01 | [SBP-B02-C01-E007-S](chapter-01/SBP-B02-C01-E007-S.sql) | solution | Hired in 2025 |
| chapter-01 | [SBP-B02-C01-E008-S](chapter-01/SBP-B02-C01-E008-S.sql) | solution | Not full-time |
| chapter-01 | [SBP-B02-C01-E009-S](chapter-01/SBP-B02-C01-E009-S.sql) | solution | People who have left |
| chapter-01 | [SBP-B02-C01-E010-S](chapter-01/SBP-B02-C01-E010-S.sql) | solution | A salary band, ends included |
| chapter-01 | [SBP-B02-C01-E010-W](chapter-01/SBP-B02-C01-E010-W.sql) | verification query (not printed; produces a number quoted in the text) | A salary band, ends included |
| chapter-01 | [SBP-B02-C01-E011-S](chapter-01/SBP-B02-C01-E011-S.sql) | solution | Finding a company by name |
| chapter-01 | [SBP-B02-C01-E012-S](chapter-01/SBP-B02-C01-E012-S.sql) | solution | Personal email addresses |
| chapter-01 | [SBP-B02-C01-E013-S](chapter-01/SBP-B02-C01-E013-S.sql) | solution | Long calls |
| chapter-01 | [SBP-B02-C01-E014-S](chapter-01/SBP-B02-C01-E014-S.sql) | solution | Top-level departments |
| chapter-01 | [SBP-B02-C01-E015-S](chapter-01/SBP-B02-C01-E015-S.sql) | solution | Open support tickets |
| chapter-01 | [SBP-B02-C01-E016-S](chapter-01/SBP-B02-C01-E016-S.sql) | solution | Multi-year contracts |
| chapter-01 | [SBP-B02-C01-E017-S](chapter-01/SBP-B02-C01-E017-S.sql) | solution | West team veterans |
| chapter-01 | [SBP-B02-C01-E018-S](chapter-01/SBP-B02-C01-E018-S.sql) | solution | Forgotten check-outs |
| chapter-01 | [SBP-B02-C01-E019-S](chapter-01/SBP-B02-C01-E019-S.sql) | solution | A percent sign in the name |
| chapter-01 | [SBP-B02-C01-E019-W](chapter-01/SBP-B02-C01-E019-W.sql) | the query as given in the problem | A percent sign in the name |
| chapter-01 | [SBP-B02-C01-E020-S](chapter-01/SBP-B02-C01-E020-S.sql) | solution | Warm leads from two channels |
| chapter-01 | [SBP-B02-C01-E020-W](chapter-01/SBP-B02-C01-E020-W.sql) | verification query (not printed; produces a number quoted in the text) | Warm leads from two channels |
| chapter-01 | [SBP-B02-C01-E021-S](chapter-01/SBP-B02-C01-E021-S.sql) | solution | Everyone except Granite Bank |
| chapter-01 | [SBP-B02-C01-E021-W](chapter-01/SBP-B02-C01-E021-W.sql) | the query as given in the problem | Everyone except Granite Bank |
| chapter-01 | [SBP-B02-C01-E022-S](chapter-01/SBP-B02-C01-E022-S.sql) | solution | Late arrivals |
| chapter-01 | [SBP-B02-C01-E023-S](chapter-01/SBP-B02-C01-E023-S.sql) | solution | One person, two spellings |
| chapter-01 | [SBP-B02-C01-E024-S](chapter-01/SBP-B02-C01-E024-S.sql) | solution | Time off that touches March |
| chapter-02 | [SBP-B02-C02-E001-S](chapter-02/SBP-B02-C02-E001-S.sql) | solution | The five newest leads |
| chapter-02 | [SBP-B02-C02-E002-S](chapter-02/SBP-B02-C02-E002-S.sql) | solution | Oldest customers first |
| chapter-02 | [SBP-B02-C02-E003-S](chapter-02/SBP-B02-C02-E003-S.sql) | solution | The five highest salaries |
| chapter-02 | [SBP-B02-C02-E004-S](chapter-02/SBP-B02-C02-E004-S.sql) | solution | Biggest deals |
| chapter-02 | [SBP-B02-C02-E005-S](chapter-02/SBP-B02-C02-E005-S.sql) | solution | A rep's latest activity |
| chapter-02 | [SBP-B02-C02-E006-S](chapter-02/SBP-B02-C02-E006-S.sql) | solution | Org chart order |
| chapter-02 | [SBP-B02-C02-E007-S](chapter-02/SBP-B02-C02-E007-S.sql) | solution | Leave calendar |
| chapter-02 | [SBP-B02-C02-E008-S](chapter-02/SBP-B02-C02-E008-S.sql) | solution | Page two of the lead list |
| chapter-02 | [SBP-B02-C02-E009-S](chapter-02/SBP-B02-C02-E009-S.sql) | solution | Newest current employees |
| chapter-02 | [SBP-B02-C02-E010-S](chapter-02/SBP-B02-C02-E010-S.sql) | solution | Quotas by quarter |
| chapter-02 | [SBP-B02-C02-E011-S](chapter-02/SBP-B02-C02-E011-S.sql) | solution | Deals by monthly value |
| chapter-02 | [SBP-B02-C02-E012-S](chapter-02/SBP-B02-C02-E012-S.sql) | solution | Unscored leads at the bottom |
| chapter-02 | [SBP-B02-C02-E012-W](chapter-02/SBP-B02-C02-E012-W.sql) | the query as given in the problem | Unscored leads at the bottom |
| chapter-02 | [SBP-B02-C02-E013-S](chapter-02/SBP-B02-C02-E013-S.sql) | solution | Lowest available stock |
| chapter-02 | [SBP-B02-C02-E014-S](chapter-02/SBP-B02-C02-E014-S.sql) | solution | Teams, newest rep first |
| chapter-02 | [SBP-B02-C02-E015-S](chapter-02/SBP-B02-C02-E015-S.sql) | solution | Top three, ties included |
| chapter-02 | [SBP-B02-C02-E016-S](chapter-02/SBP-B02-C02-E016-S.sql) | solution | The next page, without OFFSET |
| chapter-02 | [SBP-B02-C02-E017-S](chapter-02/SBP-B02-C02-E017-S.sql) | solution | When page two moves |
| chapter-02 | [SBP-B02-C02-E017-S2](chapter-02/SBP-B02-C02-E017-S2.sql) | additional step of the solution | When page two moves |
| chapter-02 | [SBP-B02-C02-E018-S](chapter-02/SBP-B02-C02-E018-S.sql) | solution | Pipeline order |
| chapter-02 | [SBP-B02-C02-E019-S](chapter-02/SBP-B02-C02-E019-S.sql) | solution | Why lumen labs comes last |
| chapter-02 | [SBP-B02-C02-E019-X](chapter-02/SBP-B02-C02-E019-X.sql) | verification query (not printed; produces a number quoted in the text) | Why lumen labs comes last |
| chapter-02 | [SBP-B02-C02-E020-S](chapter-02/SBP-B02-C02-E020-S.sql) | solution | Pin the director to the top |
| chapter-03 | [SBP-B02-C03-E001-S](chapter-03/SBP-B02-C03-E001-S.sql) | solution | Leads per status |
| chapter-03 | [SBP-B02-C03-E002-S](chapter-03/SBP-B02-C03-E002-S.sql) | solution | Where leads come from |
| chapter-03 | [SBP-B02-C03-E003-S](chapter-03/SBP-B02-C03-E003-S.sql) | solution | All signed business |
| chapter-03 | [SBP-B02-C03-E004-S](chapter-03/SBP-B02-C03-E004-S.sql) | solution | Average lead score |
| chapter-03 | [SBP-B02-C03-E005-S](chapter-03/SBP-B02-C03-E005-S.sql) | solution | How complete is the lead data? |
| chapter-03 | [SBP-B02-C03-E006-S](chapter-03/SBP-B02-C03-E006-S.sql) | solution | Current headcount by department |
| chapter-03 | [SBP-B02-C03-E006-X](chapter-03/SBP-B02-C03-E006-X.sql) | verification query (not printed; produces a number quoted in the text) | Current headcount by department |
| chapter-03 | [SBP-B02-C03-E007-S](chapter-03/SBP-B02-C03-E007-S.sql) | solution | Salary range per department |
| chapter-03 | [SBP-B02-C03-E008-S](chapter-03/SBP-B02-C03-E008-S.sql) | solution | Activity mix and time spent |
| chapter-03 | [SBP-B02-C03-E009-S](chapter-03/SBP-B02-C03-E009-S.sql) | solution | Accounts with at least one lead |
| chapter-03 | [SBP-B02-C03-E010-S](chapter-03/SBP-B02-C03-E010-S.sql) | solution | Average deal by plan |
| chapter-03 | [SBP-B02-C03-E011-S](chapter-03/SBP-B02-C03-E011-S.sql) | solution | Stock per warehouse |
| chapter-03 | [SBP-B02-C03-E012-S](chapter-03/SBP-B02-C03-E012-S.sql) | solution | First and latest lead per source |
| chapter-03 | [SBP-B02-C03-E013-S](chapter-03/SBP-B02-C03-E013-S.sql) | solution | What customers really paid per unit |
| chapter-03 | [SBP-B02-C03-E014-S](chapter-03/SBP-B02-C03-E014-S.sql) | solution | Win rate by source |
| chapter-03 | [SBP-B02-C03-E015-S](chapter-03/SBP-B02-C03-E015-S.sql) | solution | How long it takes to win |
| chapter-03 | [SBP-B02-C03-E016-S](chapter-03/SBP-B02-C03-E016-S.sql) | solution | Time spent talking |
| chapter-03 | [SBP-B02-C03-E017-S](chapter-03/SBP-B02-C03-E017-S.sql) | solution | New leads per month |
| chapter-03 | [SBP-B02-C03-E018-S](chapter-03/SBP-B02-C03-E018-S.sql) | solution | Share of each activity kind |
| chapter-03 | [SBP-B02-C03-E019-S](chapter-03/SBP-B02-C03-E019-S.sql) | solution | Activities versus leads touched |
| chapter-03 | [SBP-B02-C03-E020-S](chapter-03/SBP-B02-C03-E020-S.sql) | solution | Averages that count the blanks |
| chapter-03 | [SBP-B02-C03-E021-S](chapter-03/SBP-B02-C03-E021-S.sql) | solution | Win rate per account, safely |
| chapter-03 | [SBP-B02-C03-E021-X](chapter-03/SBP-B02-C03-E021-X.sql) | verification query (not printed; produces a number quoted in the text) | Win rate per account, safely |
| chapter-03 | [SBP-B02-C03-E022-S](chapter-03/SBP-B02-C03-E022-S.sql) | solution | Sources worth a dashboard tile |
| chapter-03 | [SBP-B02-C03-E023-S](chapter-03/SBP-B02-C03-E023-S.sql) | solution | The typical deal |
| chapter-03 | [SBP-B02-C03-E024-S](chapter-03/SBP-B02-C03-E024-S.sql) | solution | Payroll by department and type |
| chapter-03 | [SBP-B02-C03-E025-S](chapter-03/SBP-B02-C03-E025-S.sql) | solution | Subtotals and a grand total |
| chapter-03 | [SBP-B02-C03-E026-S](chapter-03/SBP-B02-C03-E026-S.sql) | solution | Each rep's usual move |
| chapter-03 | [SBP-B02-C03-E027-S](chapter-03/SBP-B02-C03-E027-S.sql) | solution | Leads that went backward |
| chapter-03 | [SBP-B02-C03-E028-S](chapter-03/SBP-B02-C03-E028-S.sql) | solution | Weighted pipeline value |
| chapter-04 | [SBP-B02-C04-E001-S](chapter-04/SBP-B02-C04-E001-S.sql) | solution | Leads with their owner |
| chapter-04 | [SBP-B02-C04-E002-S](chapter-04/SBP-B02-C04-E002-S.sql) | solution | Every lead, owned or not |
| chapter-04 | [SBP-B02-C04-E003-S](chapter-04/SBP-B02-C04-E003-S.sql) | solution | Employees with department names |
| chapter-04 | [SBP-B02-C04-E004-S](chapter-04/SBP-B02-C04-E004-S.sql) | solution | Which company signed? |
| chapter-04 | [SBP-B02-C04-E005-S](chapter-04/SBP-B02-C04-E005-S.sql) | solution | Who reports to whom |
| chapter-04 | [SBP-B02-C04-E006-S](chapter-04/SBP-B02-C04-E006-S.sql) | solution | Reps and their managers |
| chapter-04 | [SBP-B02-C04-E007-S](chapter-04/SBP-B02-C04-E007-S.sql) | solution | Platform team skills |
| chapter-04 | [SBP-B02-C04-E008-S](chapter-04/SBP-B02-C04-E008-S.sql) | solution | Activity log with names |
| chapter-04 | [SBP-B02-C04-E009-S](chapter-04/SBP-B02-C04-E009-S.sql) | solution | Departments and their parents |
| chapter-04 | [SBP-B02-C04-E010-S](chapter-04/SBP-B02-C04-E010-S.sql) | solution | Quotas with names |
| chapter-04 | [SBP-B02-C04-E011-S](chapter-04/SBP-B02-C04-E011-S.sql) | solution | Predict the row count |
| chapter-04 | [SBP-B02-C04-E012-S](chapter-04/SBP-B02-C04-E012-S.sql) | solution | Reps with an empty book |
| chapter-04 | [SBP-B02-C04-E013-S](chapter-04/SBP-B02-C04-E013-S.sql) | solution | Headcount with the empty department |
| chapter-04 | [SBP-B02-C04-E013-X](chapter-04/SBP-B02-C04-E013-X.sql) | verification query (not printed; produces a number quoted in the text) | Headcount with the empty department |
| chapter-04 | [SBP-B02-C04-E014-S](chapter-04/SBP-B02-C04-E014-S.sql) | solution | Leads and deals per account |
| chapter-04 | [SBP-B02-C04-E015-W](chapter-04/SBP-B02-C04-E015-W.sql) | the query as given in the problem | Two child tables, one lead |
| chapter-04 | [SBP-B02-C04-E015-S](chapter-04/SBP-B02-C04-E015-S.sql) | solution | Two child tables, one lead |
| chapter-04 | [SBP-B02-C04-E016-S](chapter-04/SBP-B02-C04-E016-S.sql) | solution | Who else knows Kotlin? |
| chapter-04 | [SBP-B02-C04-E017-S](chapter-04/SBP-B02-C04-E017-S.sql) | solution | Webinar attendees who are leads |
| chapter-04 | [SBP-B02-C04-E018-S](chapter-04/SBP-B02-C04-E018-S.sql) | solution | Help from outside |
| chapter-04 | [SBP-B02-C04-E019-S](chapter-04/SBP-B02-C04-E019-S.sql) | solution | Where each employee sits |
| chapter-04 | [SBP-B02-C04-E020-S](chapter-04/SBP-B02-C04-E020-S.sql) | solution | Skill coverage |
| chapter-04 | [SBP-B02-C04-E021-S](chapter-04/SBP-B02-C04-E021-S.sql) | solution | Latest lead per account |
| chapter-04 | [SBP-B02-C04-E022-S](chapter-04/SBP-B02-C04-E022-S.sql) | solution | Individuals in the account column |
| chapter-04 | [SBP-B02-C04-E022-X](chapter-04/SBP-B02-C04-E022-X.sql) | verification query (not printed; produces a number quoted in the text) | Individuals in the account column |
| chapter-04 | [SBP-B02-C04-E023-S](chapter-04/SBP-B02-C04-E023-S.sql) | solution | Leads with more than one rep |
| chapter-04 | [SBP-B02-C04-E024-S](chapter-04/SBP-B02-C04-E024-S.sql) | solution | Activities and revenue per rep |
| chapter-04 | [SBP-B02-C04-E024-X](chapter-04/SBP-B02-C04-E024-X.sql) | verification query (not printed; produces a number quoted in the text) | Activities and revenue per rep |
| chapter-04 | [SBP-B02-C04-E024-W](chapter-04/SBP-B02-C04-E024-W.sql) | the query as given in the problem | Activities and revenue per rep |
| chapter-04 | [SBP-B02-C04-E025-S](chapter-04/SBP-B02-C04-E025-S.sql) | solution | Quota attainment |
| chapter-04 | [SBP-B02-C04-E025-X](chapter-04/SBP-B02-C04-E025-X.sql) | verification query (not printed; produces a number quoted in the text) | Quota attainment |
| chapter-04 | [SBP-B02-C04-E026-S](chapter-04/SBP-B02-C04-E026-S.sql) | solution | Pairs of colleagues with a common skill |
| chapter-04 | [SBP-B02-C04-E027-S](chapter-04/SBP-B02-C04-E027-S.sql) | solution | Two levels up |
| chapter-04 | [SBP-B02-C04-E027-X](chapter-04/SBP-B02-C04-E027-X.sql) | verification query (not printed; produces a number quoted in the text) | Two levels up |
| chapter-04 | [SBP-B02-C04-E028-S](chapter-04/SBP-B02-C04-E028-S.sql) | solution | Paid more than the department average |
| chapter-04 | [SBP-B02-C04-E029-S](chapter-04/SBP-B02-C04-E029-S.sql) | solution | How many people attended? |
| chapter-04 | [SBP-B02-C04-E029-W](chapter-04/SBP-B02-C04-E029-W.sql) | verification query (not printed; produces a number quoted in the text) | How many people attended? |
| chapter-04 | [SBP-B02-C04-E030-S](chapter-04/SBP-B02-C04-E030-S.sql) | solution | Newsletter versus lead list |
| chapter-04 | [SBP-B02-C04-E031-S](chapter-04/SBP-B02-C04-E031-S.sql) | solution | Live time by industry |
| chapter-04 | [SBP-B02-C04-E031-X](chapter-04/SBP-B02-C04-E031-X.sql) | verification query (not printed; produces a number quoted in the text) | Live time by industry |
| chapter-04 | [SBP-B02-C04-E032-S](chapter-04/SBP-B02-C04-E032-S.sql) | solution | One row per account, four measures |
| chapter-04 | [SBP-B02-C04-E032-X](chapter-04/SBP-B02-C04-E032-X.sql) | the query as given in the problem | One row per account, four measures |
| chapter-05 | [SBP-B02-C05-E001-S](chapter-05/SBP-B02-C05-E001-S.sql) | solution | Leads nobody has worked |
| chapter-05 | [SBP-B02-C05-E002-S](chapter-05/SBP-B02-C05-E002-S.sql) | solution | Accounts that never signed |
| chapter-05 | [SBP-B02-C05-E003-S](chapter-05/SBP-B02-C05-E003-S.sql) | solution | Imports with no usable email |
| chapter-05 | [SBP-B02-C05-E004-S](chapter-05/SBP-B02-C05-E004-S.sql) | solution | Employees with no skills on file |
| chapter-05 | [SBP-B02-C05-E005-S](chapter-05/SBP-B02-C05-E005-S.sql) | solution | Exact duplicates in the webinar list |
| chapter-05 | [SBP-B02-C05-E006-S](chapter-05/SBP-B02-C05-E006-S.sql) | solution | Missing Q3 quotas |
| chapter-05 | [SBP-B02-C05-E007-S](chapter-05/SBP-B02-C05-E007-S.sql) | solution | Gaps in the lead table |
| chapter-05 | [SBP-B02-C05-E008-S](chapter-05/SBP-B02-C05-E008-S.sql) | solution | How many people are in the import? |
| chapter-05 | [SBP-B02-C05-E009-S](chapter-05/SBP-B02-C05-E009-S.sql) | solution | Duplicates hiding behind spelling |
| chapter-05 | [SBP-B02-C05-E010-S](chapter-05/SBP-B02-C05-E010-S.sql) | solution | Keep the latest copy |
| chapter-05 | [SBP-B02-C05-E010-X](chapter-05/SBP-B02-C05-E010-X.sql) | verification query (not printed; produces a number quoted in the text) | Keep the latest copy |
| chapter-05 | [SBP-B02-C05-E011-S](chapter-05/SBP-B02-C05-E011-S.sql) | solution | Real attendance per webinar |
| chapter-05 | [SBP-B02-C05-E012-S](chapter-05/SBP-B02-C05-E012-S.sql) | solution | Imports that are already leads |
| chapter-05 | [SBP-B02-C05-E013-S](chapter-05/SBP-B02-C05-E013-S.sql) | solution | Genuinely new contacts |
| chapter-05 | [SBP-B02-C05-E014-S](chapter-05/SBP-B02-C05-E014-S.sql) | solution | Copies that disagree |
| chapter-05 | [SBP-B02-C05-E015-S](chapter-05/SBP-B02-C05-E015-S.sql) | solution | Unsubscribed, then showed up |
| chapter-05 | [SBP-B02-C05-E016-W](chapter-05/SBP-B02-C05-E016-W.sql) | the query as given in the problem | When NOT IN finds nobody |
| chapter-05 | [SBP-B02-C05-E016-S](chapter-05/SBP-B02-C05-E016-S.sql) | solution | When NOT IN finds nobody |
| chapter-05 | [SBP-B02-C05-E017-S](chapter-05/SBP-B02-C05-E017-S.sql) | solution | Companies we don't know |
| chapter-05 | [SBP-B02-C05-E018-S](chapter-05/SBP-B02-C05-E018-S.sql) | solution | Same name, more than once |
| chapter-05 | [SBP-B02-C05-E019-S](chapter-05/SBP-B02-C05-E019-S.sql) | solution | Unexplained absences |
| chapter-05 | [SBP-B02-C05-E020-S](chapter-05/SBP-B02-C05-E020-S.sql) | solution | Which copies to delete |
| chapter-05 | [SBP-B02-C05-E021-S](chapter-05/SBP-B02-C05-E021-S.sql) | solution | Keep the newest row, but not its blanks |
| chapter-05 | [SBP-B02-C05-E021-X](chapter-05/SBP-B02-C05-E021-X.sql) | verification query (not printed; produces a number quoted in the text) | Keep the newest row, but not its blanks |
| chapter-05 | [SBP-B02-C05-E022-S](chapter-05/SBP-B02-C05-E022-S.sql) | solution | Present while on leave |
| chapter-05 | [SBP-B02-C05-E023-S](chapter-05/SBP-B02-C05-E023-S.sql) | solution | Overlapping leave requests |
| chapter-05 | [SBP-B02-C05-E024-S](chapter-05/SBP-B02-C05-E024-S.sql) | solution | A clean contact list |
| chapter-05 | [SBP-B02-C05-E024-X](chapter-05/SBP-B02-C05-E024-X.sql) | verification query (not printed; produces a number quoted in the text) | A clean contact list |
| chapter-06 | [SBP-B02-C06-E001-S](chapter-06/SBP-B02-C06-E001-S.sql) | solution | Better than average |
| chapter-06 | [SBP-B02-C06-E002-S](chapter-06/SBP-B02-C06-E002-S.sql) | solution | Everyone in Engineering's teams |
| chapter-06 | [SBP-B02-C06-E003-S](chapter-06/SBP-B02-C06-E003-S.sql) | solution | Everyone marketing has reached |
| chapter-06 | [SBP-B02-C06-E004-S](chapter-06/SBP-B02-C06-E004-S.sql) | solution | All sign-ups, repeats included |
| chapter-06 | [SBP-B02-C06-E005-S](chapter-06/SBP-B02-C06-E005-S.sql) | solution | On both lists |
| chapter-06 | [SBP-B02-C06-E006-S](chapter-06/SBP-B02-C06-E006-S.sql) | solution | Readers who never showed up |
| chapter-06 | [SBP-B02-C06-E007-S](chapter-06/SBP-B02-C06-E007-S.sql) | solution | Activity count on every lead |
| chapter-06 | [SBP-B02-C06-E008-S](chapter-06/SBP-B02-C06-E008-S.sql) | solution | Top earner in each department |
| chapter-06 | [SBP-B02-C06-E009-S](chapter-06/SBP-B02-C06-E009-S.sql) | solution | Leads that got a meeting |
| chapter-06 | [SBP-B02-C06-E010-S](chapter-06/SBP-B02-C06-E010-S.sql) | solution | Worked, but never met |
| chapter-06 | [SBP-B02-C06-E011-W](chapter-06/SBP-B02-C06-E011-W.sql) | the query as given in the problem | More than one row returned |
| chapter-06 | [SBP-B02-C06-E011-S](chapter-06/SBP-B02-C06-E011-S.sql) | solution | More than one row returned |
| chapter-06 | [SBP-B02-C06-E011-X](chapter-06/SBP-B02-C06-E011-X.sql) | verification query (not printed; produces a number quoted in the text) | More than one row returned |
| chapter-06 | [SBP-B02-C06-E012-S](chapter-06/SBP-B02-C06-E012-S.sql) | solution | IN or EXISTS? |
| chapter-06 | [SBP-B02-C06-E012-S2](chapter-06/SBP-B02-C06-E012-S2.sql) | additional step of the solution | IN or EXISTS? |
| chapter-06 | [SBP-B02-C06-E013-S](chapter-06/SBP-B02-C06-E013-S.sql) | solution | Duplicates in a set difference |
| chapter-06 | [SBP-B02-C06-E014-S](chapter-06/SBP-B02-C06-E014-S.sql) | solution | One timeline from two lists |
| chapter-06 | [SBP-B02-C06-E015-S](chapter-06/SBP-B02-C06-E015-S.sql) | solution | Average activities per lead, by status |
| chapter-06 | [SBP-B02-C06-E016-S](chapter-06/SBP-B02-C06-E016-S.sql) | solution | Bigger than every growth deal |
| chapter-06 | [SBP-B02-C06-E017-S](chapter-06/SBP-B02-C06-E017-S.sql) | solution | Each lead's latest activity |
| chapter-06 | [SBP-B02-C06-E018-S](chapter-06/SBP-B02-C06-E018-S.sql) | solution | Ready for the mobile team |
| chapter-06 | [SBP-B02-C06-E019-S](chapter-06/SBP-B02-C06-E019-S.sql) | solution | On exactly one list |
| chapter-06 | [SBP-B02-C06-E020-S](chapter-06/SBP-B02-C06-E020-S.sql) | solution | Every lead met in person |
| chapter-06 | [SBP-B02-C06-E021-S](chapter-06/SBP-B02-C06-E021-S.sql) | solution | Second-highest salary per department |
| chapter-06 | [SBP-B02-C06-E022-S](chapter-06/SBP-B02-C06-E022-S.sql) | solution | A running count, the old way |
| chapter-06 | [SBP-B02-C06-E023-W](chapter-06/SBP-B02-C06-E023-W.sql) | the query as given in the problem | Where the parentheses go |
| chapter-06 | [SBP-B02-C06-E023-S](chapter-06/SBP-B02-C06-E023-S.sql) | solution | Where the parentheses go |
| chapter-06 | [SBP-B02-C06-E024-S](chapter-06/SBP-B02-C06-E024-S.sql) | solution | Two latest activities per rep |
| chapter-06 | [SBP-B02-C06-E025-S](chapter-06/SBP-B02-C06-E025-S.sql) | solution | Overlap between audiences |
| chapter-06 | [SBP-B02-C06-E025-X](chapter-06/SBP-B02-C06-E025-X.sql) | verification query (not printed; produces a number quoted in the text) | Overlap between audiences |
| chapter-07 | [SBP-B02-C07-E001-S](chapter-07/SBP-B02-C07-E001-S.sql) | solution | Signed value by month, in steps |
| chapter-07 | [SBP-B02-C07-E002-S](chapter-07/SBP-B02-C07-E002-S.sql) | solution | Open leads per team |
| chapter-07 | [SBP-B02-C07-E003-S](chapter-07/SBP-B02-C07-E003-S.sql) | solution | Bigger than the typical department |
| chapter-07 | [SBP-B02-C07-E004-S](chapter-07/SBP-B02-C07-E004-S.sql) | solution | Twelve months, recursively |
| chapter-07 | [SBP-B02-C07-E005-S](chapter-07/SBP-B02-C07-E005-S.sql) | solution | Everyone under the VP of Engineering |
| chapter-07 | [SBP-B02-C07-E006-S](chapter-07/SBP-B02-C07-E006-S.sql) | solution | Department paths |
| chapter-07 | [SBP-B02-C07-E006-X](chapter-07/SBP-B02-C07-E006-X.sql) | verification query (not printed; produces a number quoted in the text) | Department paths |
| chapter-07 | [SBP-B02-C07-E007-S](chapter-07/SBP-B02-C07-E007-S.sql) | solution | The chain above a new hire |
| chapter-07 | [SBP-B02-C07-E008-S](chapter-07/SBP-B02-C07-E008-S.sql) | solution | How far leads get |
| chapter-07 | [SBP-B02-C07-E009-S](chapter-07/SBP-B02-C07-E009-S.sql) | solution | Whose leads came to the webinars? |
| chapter-07 | [SBP-B02-C07-E010-S](chapter-07/SBP-B02-C07-E010-S.sql) | solution | The audience overlap, rewritten |
| chapter-07 | [SBP-B02-C07-E011-S](chapter-07/SBP-B02-C07-E011-S.sql) | solution | Salary on New Year's Day |
| chapter-07 | [SBP-B02-C07-E011-X](chapter-07/SBP-B02-C07-E011-X.sql) | verification query (not printed; produces a number quoted in the text) | Salary on New Year's Day |
| chapter-07 | [SBP-B02-C07-E012-S](chapter-07/SBP-B02-C07-E012-S.sql) | solution | The 2025 raise |
| chapter-07 | [SBP-B02-C07-E012-X](chapter-07/SBP-B02-C07-E012-X.sql) | verification query (not printed; produces a number quoted in the text) | The 2025 raise |
| chapter-07 | [SBP-B02-C07-E013-S](chapter-07/SBP-B02-C07-E013-S.sql) | solution | Span of control |
| chapter-07 | [SBP-B02-C07-E014-S](chapter-07/SBP-B02-C07-E014-S.sql) | solution | Payroll up the tree |
| chapter-07 | [SBP-B02-C07-E015-S](chapter-07/SBP-B02-C07-E015-S.sql) | solution | A referral loop |
| chapter-07 | [SBP-B02-C07-E016-S](chapter-07/SBP-B02-C07-E016-S.sql) | solution | Activities per week, including quiet weeks |
| chapter-07 | [SBP-B02-C07-E017-S](chapter-07/SBP-B02-C07-E017-S.sql) | solution | Time spent in each stage |
| chapter-07 | [SBP-B02-C07-E018-S](chapter-07/SBP-B02-C07-E018-S.sql) | solution | The closest common manager |
| chapter-07 | [SBP-B02-C07-E019-S](chapter-07/SBP-B02-C07-E019-S.sql) | solution | A printable org chart |
| chapter-07 | [SBP-B02-C07-E020-S](chapter-07/SBP-B02-C07-E020-S.sql) | solution | Q4 team forecast |
| chapter-07 | [SBP-B02-C07-E020-X](chapter-07/SBP-B02-C07-E020-X.sql) | the query as given in the problem | Q4 team forecast |
| chapter-08 | [SBP-B02-C08-E001-S](chapter-08/SBP-B02-C08-E001-S.sql) | solution | Numbering each lead's activities |
| chapter-08 | [SBP-B02-C08-E001-X](chapter-08/SBP-B02-C08-E001-X.sql) | verification query (not printed; produces a number quoted in the text) | Numbering each lead's activities |
| chapter-08 | [SBP-B02-C08-E002-S](chapter-08/SBP-B02-C08-E002-S.sql) | solution | Salary next to the department average |
| chapter-08 | [SBP-B02-C08-E003-S](chapter-08/SBP-B02-C08-E003-S.sql) | solution | Three ways to rank |
| chapter-08 | [SBP-B02-C08-E004-S](chapter-08/SBP-B02-C08-E004-S.sql) | solution | Share of the department's payroll |
| chapter-08 | [SBP-B02-C08-E005-S](chapter-08/SBP-B02-C08-E005-S.sql) | solution | Signed value to date |
| chapter-08 | [SBP-B02-C08-E006-S](chapter-08/SBP-B02-C08-E006-S.sql) | solution | Days between touches |
| chapter-08 | [SBP-B02-C08-E006-X](chapter-08/SBP-B02-C08-E006-X.sql) | verification query (not printed; produces a number quoted in the text) | Days between touches |
| chapter-08 | [SBP-B02-C08-E007-S](chapter-08/SBP-B02-C08-E007-S.sql) | solution | Time in each stage, the window way |
| chapter-08 | [SBP-B02-C08-E008-S](chapter-08/SBP-B02-C08-E008-S.sql) | solution | First and last touch |
| chapter-08 | [SBP-B02-C08-E009-S](chapter-08/SBP-B02-C08-E009-S.sql) | solution | Exactly two per department |
| chapter-08 | [SBP-B02-C08-E010-S](chapter-08/SBP-B02-C08-E010-S.sql) | solution | The top two salary levels |
| chapter-08 | [SBP-B02-C08-E011-S](chapter-08/SBP-B02-C08-E011-S.sql) | solution | Each rep's share of the work |
| chapter-08 | [SBP-B02-C08-E012-S](chapter-08/SBP-B02-C08-E012-S.sql) | solution | Score quartiles |
| chapter-08 | [SBP-B02-C08-E013-S](chapter-08/SBP-B02-C08-E013-S.sql) | solution | ROWS versus RANGE |
| chapter-08 | [SBP-B02-C08-E014-S](chapter-08/SBP-B02-C08-E014-S.sql) | solution | A moving average of call length |
| chapter-08 | [SBP-B02-C08-E015-S](chapter-08/SBP-B02-C08-E015-S.sql) | solution | Lead flow by source |
| chapter-08 | [SBP-B02-C08-E015-X](chapter-08/SBP-B02-C08-E015-X.sql) | verification query (not printed; produces a number quoted in the text) | Lead flow by source |
| chapter-08 | [SBP-B02-C08-E016-S](chapter-08/SBP-B02-C08-E016-S.sql) | solution | Perfect-attendance streaks |
| chapter-08 | [SBP-B02-C08-E016-X](chapter-08/SBP-B02-C08-E016-X.sql) | verification query (not printed; produces a number quoted in the text) | Perfect-attendance streaks |
| chapter-08 | [SBP-B02-C08-E017-S](chapter-08/SBP-B02-C08-E017-S.sql) | solution | Every raise, and the biggest |
| chapter-08 | [SBP-B02-C08-E017-X](chapter-08/SBP-B02-C08-E017-X.sql) | verification query (not printed; produces a number quoted in the text) | Every raise, and the biggest |
| chapter-08 | [SBP-B02-C08-E018-S](chapter-08/SBP-B02-C08-E018-S.sql) | solution | Q3 leaderboard |
| chapter-08 | [SBP-B02-C08-E019-S](chapter-08/SBP-B02-C08-E019-S.sql) | solution | Best lead per account |
| chapter-08 | [SBP-B02-C08-E020-S](chapter-08/SBP-B02-C08-E020-S.sql) | solution | Gaps in the pay ladder |
| chapter-08 | [SBP-B02-C08-E020-X](chapter-08/SBP-B02-C08-E020-X.sql) | verification query (not printed; produces a number quoted in the text) | Gaps in the pay ladder |
| chapter-08 | [SBP-B02-C08-E021-S](chapter-08/SBP-B02-C08-E021-S.sql) | solution | Headcount over time |
| chapter-08 | [SBP-B02-C08-E022-S](chapter-08/SBP-B02-C08-E022-S.sql) | solution | Longest drought between wins |
| chapter-08 | [SBP-B02-C08-E023-S](chapter-08/SBP-B02-C08-E023-S.sql) | solution | Above their channel's average |
| chapter-08 | [SBP-B02-C08-E024-S](chapter-08/SBP-B02-C08-E024-S.sql) | solution | First-touch attribution |
| chapter-08 | [SBP-B02-C08-E024-X](chapter-08/SBP-B02-C08-E024-X.sql) | verification query (not printed; produces a number quoted in the text) | First-touch attribution |
| chapter-08 | [SBP-B02-C08-E025-S](chapter-08/SBP-B02-C08-E025-S.sql) | solution | Ranking inside the month |
| chapter-08 | [SBP-B02-C08-E026-S](chapter-08/SBP-B02-C08-E026-S.sql) | solution | Engagement bursts |
| chapter-08 | [SBP-B02-C08-E027-S](chapter-08/SBP-B02-C08-E027-S.sql) | solution | The day they made quota |
| chapter-08 | [SBP-B02-C08-E027-X](chapter-08/SBP-B02-C08-E027-X.sql) | verification query (not printed; produces a number quoted in the text) | The day they made quota |
| chapter-08 | [SBP-B02-C08-E028-S](chapter-08/SBP-B02-C08-E028-S.sql) | solution | Rank the duplicates instead of hiding them |
| chapter-08 | [SBP-B02-C08-E028-X](chapter-08/SBP-B02-C08-E028-X.sql) | verification query (not printed; produces a number quoted in the text) | Rank the duplicates instead of hiding them |
| chapter-08 | [SBP-B02-C08-E029-S](chapter-08/SBP-B02-C08-E029-S.sql) | solution | Each rep's busiest and quietest month |
| chapter-08 | [SBP-B02-C08-E030-S](chapter-08/SBP-B02-C08-E030-S.sql) | solution | Hours this week versus last |
| chapter-08 | [SBP-B02-C08-E030-X](chapter-08/SBP-B02-C08-E030-X.sql) | verification query (not printed; produces a number quoted in the text) | Hours this week versus last |
| chapter-09 | [SBP-B02-C09-E001-S](chapter-09/SBP-B02-C09-E001-S.sql) | solution | Leads per month, labeled |
| chapter-09 | [SBP-B02-C09-E002-S](chapter-09/SBP-B02-C09-E002-S.sql) | solution | Northstar orders by month |
| chapter-09 | [SBP-B02-C09-E003-S](chapter-09/SBP-B02-C09-E003-S.sql) | solution | Month over month |
| chapter-09 | [SBP-B02-C09-E003-X](chapter-09/SBP-B02-C09-E003-X.sql) | verification query (not printed; produces a number quoted in the text) | Month over month |
| chapter-09 | [SBP-B02-C09-E004-S](chapter-09/SBP-B02-C09-E004-S.sql) | solution | Every week, even the empty one |
| chapter-09 | [SBP-B02-C09-E004-X](chapter-09/SBP-B02-C09-E004-X.sql) | verification query (not printed; produces a number quoted in the text) | Every week, even the empty one |
| chapter-09 | [SBP-B02-C09-E005-S](chapter-09/SBP-B02-C09-E005-S.sql) | solution | The shape of a week |
| chapter-09 | [SBP-B02-C09-E005-X](chapter-09/SBP-B02-C09-E005-X.sql) | verification query (not printed; produces a number quoted in the text) | The shape of a week |
| chapter-09 | [SBP-B02-C09-E006-S](chapter-09/SBP-B02-C09-E006-S.sql) | solution | Quarter by source |
| chapter-09 | [SBP-B02-C09-E007-S](chapter-09/SBP-B02-C09-E007-S.sql) | solution | From signup to first order |
| chapter-09 | [SBP-B02-C09-E007-X](chapter-09/SBP-B02-C09-E007-X.sql) | verification query (not printed; produces a number quoted in the text) | From signup to first order |
| chapter-09 | [SBP-B02-C09-E008-S](chapter-09/SBP-B02-C09-E008-S.sql) | solution | Who came back |
| chapter-09 | [SBP-B02-C09-E009-S](chapter-09/SBP-B02-C09-E009-S.sql) | solution | How fast does a lead get a first touch? |
| chapter-09 | [SBP-B02-C09-E009-X](chapter-09/SBP-B02-C09-E009-X.sql) | verification query (not printed; produces a number quoted in the text) | How fast does a lead get a first touch? |
| chapter-09 | [SBP-B02-C09-E010-S](chapter-09/SBP-B02-C09-E010-S.sql) | solution | Hour by hour |
| chapter-09 | [SBP-B02-C09-E010-X](chapter-09/SBP-B02-C09-E010-X.sql) | verification query (not printed; produces a number quoted in the text) | Hour by hour |
| chapter-09 | [SBP-B02-C09-E011-S](chapter-09/SBP-B02-C09-E011-S.sql) | solution | Months in New York time |
| chapter-09 | [SBP-B02-C09-E011-T](chapter-09/SBP-B02-C09-E011-T.sql) | additional step of the solution | Months in New York time |
| chapter-09 | [SBP-B02-C09-E012-S](chapter-09/SBP-B02-C09-E012-S.sql) | solution | A rolling 30 days |
| chapter-09 | [SBP-B02-C09-E012-X](chapter-09/SBP-B02-C09-E012-X.sql) | verification query (not printed; produces a number quoted in the text) | A rolling 30 days |
| chapter-09 | [SBP-B02-C09-E013-S](chapter-09/SBP-B02-C09-E013-S.sql) | solution | Lead cohorts by month |
| chapter-09 | [SBP-B02-C09-E014-S](chapter-09/SBP-B02-C09-E014-S.sql) | solution | Northstar retention by first-order month |
| chapter-09 | [SBP-B02-C09-E015-S](chapter-09/SBP-B02-C09-E015-S.sql) | solution | Quarter to date |
| chapter-09 | [SBP-B02-C09-E015-X](chapter-09/SBP-B02-C09-E015-X.sql) | verification query (not printed; produces a number quoted in the text) | Quarter to date |
| chapter-09 | [SBP-B02-C09-E016-S](chapter-09/SBP-B02-C09-E016-S.sql) | solution | The pipeline at each month end |
| chapter-09 | [SBP-B02-C09-E017-S](chapter-09/SBP-B02-C09-E017-S.sql) | solution | Hiring cohorts and who stayed |
| chapter-09 | [SBP-B02-C09-E018-S](chapter-09/SBP-B02-C09-E018-S.sql) | solution | Reordered within 30 days |
| chapter-09 | [SBP-B02-C09-E018-X](chapter-09/SBP-B02-C09-E018-X.sql) | verification query (not printed; produces a number quoted in the text) | Reordered within 30 days |
| chapter-09 | [SBP-B02-C09-E019-S](chapter-09/SBP-B02-C09-E019-S.sql) | solution | Q3 against Q4, rep by rep |
| chapter-09 | [SBP-B02-C09-E020-S](chapter-09/SBP-B02-C09-E020-S.sql) | solution | An engagement cohort table |
| chapter-09 | [SBP-B02-C09-E021-S](chapter-09/SBP-B02-C09-E021-S.sql) | solution | Attendance against what was expected |
| chapter-09 | [SBP-B02-C09-E021-X](chapter-09/SBP-B02-C09-E021-X.sql) | verification query (not printed; produces a number quoted in the text) | Attendance against what was expected |
| chapter-09 | [SBP-B02-C09-E022-S](chapter-09/SBP-B02-C09-E022-S.sql) | solution | New, returning, reactivated, lapsed |
| chapter-10 | [SBP-B02-C10-E001-S](chapter-10/SBP-B02-C10-E001-S.sql) | solution | A new lead by hand |
| chapter-10 | [SBP-B02-C10-E002-S](chapter-10/SBP-B02-C10-E002-S.sql) | solution | Fixing a name |
| chapter-10 | [SBP-B02-C10-E003-S](chapter-10/SBP-B02-C10-E003-S.sql) | solution | Removing the empty import |
| chapter-10 | [SBP-B02-C10-E004-W](chapter-10/SBP-B02-C10-E004-W.sql) | the query as given in the problem | The status that doesn't exist |
| chapter-10 | [SBP-B02-C10-E004-S](chapter-10/SBP-B02-C10-E004-S.sql) | solution | The status that doesn't exist |
| chapter-10 | [SBP-B02-C10-E005-S](chapter-10/SBP-B02-C10-E005-S.sql) | solution | Next quarter's quotas |
| chapter-10 | [SBP-B02-C10-E005-X](chapter-10/SBP-B02-C10-E005-X.sql) | verification query (not printed; produces a number quoted in the text) | Next quarter's quotas |
| chapter-10 | [SBP-B02-C10-E006-S](chapter-10/SBP-B02-C10-E006-S.sql) | solution | Estimates that turned into deals |
| chapter-10 | [SBP-B02-C10-E007-P](chapter-10/SBP-B02-C10-E007-P.sql) | additional step of the solution | Covering for Omar |
| chapter-10 | [SBP-B02-C10-E007-S](chapter-10/SBP-B02-C10-E007-S.sql) | solution | Covering for Omar |
| chapter-10 | [SBP-B02-C10-E008-S](chapter-10/SBP-B02-C10-E008-S.sql) | solution | A request to be forgotten |
| chapter-10 | [SBP-B02-C10-E009-S](chapter-10/SBP-B02-C10-E009-S.sql) | solution | Subscribe, or subscribe again |
| chapter-10 | [SBP-B02-C10-E010-W](chapter-10/SBP-B02-C10-E010-W.sql) | the query as given in the problem | The constraint that didn't catch it |
| chapter-10 | [SBP-B02-C10-E010-S](chapter-10/SBP-B02-C10-E010-S.sql) | solution | The constraint that didn't catch it |
| chapter-10 | [SBP-B02-C10-E010-T](chapter-10/SBP-B02-C10-E010-T.sql) | additional step of the solution | The constraint that didn't catch it |
| chapter-10 | [SBP-B02-C10-E011-W](chapter-10/SBP-B02-C10-E011-W.sql) | the query as given in the problem | Removing a rep |
| chapter-10 | [SBP-B02-C10-E011-S](chapter-10/SBP-B02-C10-E011-S.sql) | solution | Removing a rep |
| chapter-10 | [SBP-B02-C10-E012-S](chapter-10/SBP-B02-C10-E012-S.sql) | solution | Credit for showing up |
| chapter-10 | [SBP-B02-C10-E013-S](chapter-10/SBP-B02-C10-E013-S.sql) | solution | A raise with its paper trail |
| chapter-10 | [SBP-B02-C10-E014-S](chapter-10/SBP-B02-C10-E014-S.sql) | solution | Deleting the extra copies |
| chapter-10 | [SBP-B02-C10-E014-X](chapter-10/SBP-B02-C10-E014-X.sql) | verification query (not printed; produces a number quoted in the text) | Deleting the extra copies |
| chapter-10 | [SBP-B02-C10-E015-S](chapter-10/SBP-B02-C10-E015-S.sql) | solution | From import to lead |
| chapter-10 | [SBP-B02-C10-E016-S](chapter-10/SBP-B02-C10-E016-S.sql) | solution | Winning a deal, all of it |
| chapter-10 | [SBP-B02-C10-E017-S](chapter-10/SBP-B02-C10-E017-S.sql) | solution | A transfer with dates |
| chapter-10 | [SBP-B02-C10-E018-W](chapter-10/SBP-B02-C10-E018-W.sql) | the query as given in the problem | Adding a rule to dirty data |
| chapter-10 | [SBP-B02-C10-E018-S](chapter-10/SBP-B02-C10-E018-S.sql) | solution | Adding a rule to dirty data |
| chapter-10 | [SBP-B02-C10-E018-T](chapter-10/SBP-B02-C10-E018-T.sql) | additional step of the solution | Adding a rule to dirty data |
| chapter-10 | [SBP-B02-C10-E019-W](chapter-10/SBP-B02-C10-E019-W.sql) | the query as given in the problem | Undoing a bad script |
| chapter-10 | [SBP-B02-C10-E019-S](chapter-10/SBP-B02-C10-E019-S.sql) | solution | Undoing a bad script |
| chapter-10 | [SBP-B02-C10-E019-X](chapter-10/SBP-B02-C10-E019-X.sql) | the query as given in the problem | Undoing a bad script |
| chapter-10 | [SBP-B02-C10-E020-R](chapter-10/SBP-B02-C10-E020-R.sql) | additional step of the solution | Merging a duplicate customer |
| chapter-10 | [SBP-B02-C10-E020-S](chapter-10/SBP-B02-C10-E020-S.sql) | solution | Merging a duplicate customer |
| chapter-11 | [SBP-B02-C11-D001-X](chapter-11/SBP-B02-C11-D001-X.sql) | the query as given in the problem | Nobody is a manager? |
| chapter-11 | [SBP-B02-C11-D001-S](chapter-11/SBP-B02-C11-D001-S.sql) | solution | Nobody is a manager? |
| chapter-11 | [SBP-B02-C11-D002-X](chapter-11/SBP-B02-C11-D002-X.sql) | the query as given in the problem | Tom's one activity |
| chapter-11 | [SBP-B02-C11-D002-S](chapter-11/SBP-B02-C11-D002-S.sql) | solution | Tom's one activity |
| chapter-11 | [SBP-B02-C11-D003-X](chapter-11/SBP-B02-C11-D003-X.sql) | the query as given in the problem | Open leads that are closed |
| chapter-11 | [SBP-B02-C11-D003-S](chapter-11/SBP-B02-C11-D003-S.sql) | solution | Open leads that are closed |
| chapter-11 | [SBP-B02-C11-D004-X](chapter-11/SBP-B02-C11-D004-X.sql) | the query as given in the problem | A win rate of zero |
| chapter-11 | [SBP-B02-C11-D004-S](chapter-11/SBP-B02-C11-D004-S.sql) | solution | A win rate of zero |
| chapter-11 | [SBP-B02-C11-D005-X](chapter-11/SBP-B02-C11-D005-X.sql) | the query as given in the problem | August is missing a day |
| chapter-11 | [SBP-B02-C11-D005-S](chapter-11/SBP-B02-C11-D005-S.sql) | solution | August is missing a day |
| chapter-11 | [SBP-B02-C11-D006-X](chapter-11/SBP-B02-C11-D006-X.sql) | the query as given in the problem | August comes first |
| chapter-11 | [SBP-B02-C11-D006-S](chapter-11/SBP-B02-C11-D006-S.sql) | solution | August comes first |
| chapter-11 | [SBP-B02-C11-D007-X](chapter-11/SBP-B02-C11-D007-X.sql) | the query as given in the problem | The lab that wasn't found |
| chapter-11 | [SBP-B02-C11-D007-S](chapter-11/SBP-B02-C11-D007-S.sql) | solution | The lab that wasn't found |
| chapter-11 | [SBP-B02-C11-D008-X](chapter-11/SBP-B02-C11-D008-X.sql) | the query as given in the problem | Cold leads that were never scored |
| chapter-11 | [SBP-B02-C11-D008-S](chapter-11/SBP-B02-C11-D008-S.sql) | solution | Cold leads that were never scored |
| chapter-11 | [SBP-B02-C11-D009-X](chapter-11/SBP-B02-C11-D009-X.sql) | the query as given in the problem | Every lead had a meeting |
| chapter-11 | [SBP-B02-C11-D009-S](chapter-11/SBP-B02-C11-D009-S.sql) | solution | Every lead had a meeting |
| chapter-11 | [SBP-B02-C11-D010-X](chapter-11/SBP-B02-C11-D010-X.sql) | the query as given in the problem | The accounts that vanished |
| chapter-11 | [SBP-B02-C11-D010-S](chapter-11/SBP-B02-C11-D010-S.sql) | solution | The accounts that vanished |
| chapter-11 | [SBP-B02-C11-D010-X2](chapter-11/SBP-B02-C11-D010-X2.sql) | verification query (not printed; produces a number quoted in the text) | The accounts that vanished |
| chapter-11 | [SBP-B02-C11-D011-X](chapter-11/SBP-B02-C11-D011-X.sql) | the query as given in the problem | More money than was signed |
| chapter-11 | [SBP-B02-C11-D011-S](chapter-11/SBP-B02-C11-D011-S.sql) | solution | More money than was signed |
| chapter-11 | [SBP-B02-C11-D011-T](chapter-11/SBP-B02-C11-D011-T.sql) | verification query (not printed; produces a number quoted in the text) | More money than was signed |
| chapter-11 | [SBP-B02-C11-D012-X](chapter-11/SBP-B02-C11-D012-X.sql) | the query as given in the problem | Leads with three current stages |
| chapter-11 | [SBP-B02-C11-D012-S](chapter-11/SBP-B02-C11-D012-S.sql) | solution | Leads with three current stages |
| chapter-11 | [SBP-B02-C11-D012-T](chapter-11/SBP-B02-C11-D012-T.sql) | verification query (not printed; produces a number quoted in the text) | Leads with three current stages |
| chapter-11 | [SBP-B02-C11-D013-X](chapter-11/SBP-B02-C11-D013-X.sql) | the query as given in the problem | Above average, but which average? |
| chapter-11 | [SBP-B02-C11-D013-S](chapter-11/SBP-B02-C11-D013-S.sql) | solution | Above average, but which average? |
| chapter-11 | [SBP-B02-C11-D014-X](chapter-11/SBP-B02-C11-D014-X.sql) | the query as given in the problem | Two current salaries |
| chapter-11 | [SBP-B02-C11-D014-S](chapter-11/SBP-B02-C11-D014-S.sql) | solution | Two current salaries |
| chapter-11 | [SBP-B02-C11-D014-T](chapter-11/SBP-B02-C11-D014-T.sql) | verification query (not printed; produces a number quoted in the text) | Two current salaries |
| chapter-11 | [SBP-B02-C11-D015-X](chapter-11/SBP-B02-C11-D015-X.sql) | the query as given in the problem | A flattering meeting rate |
| chapter-11 | [SBP-B02-C11-D015-S](chapter-11/SBP-B02-C11-D015-S.sql) | solution | A flattering meeting rate |
| chapter-11 | [SBP-B02-C11-D016-X](chapter-11/SBP-B02-C11-D016-X.sql) | the query as given in the problem | Where did the minutes go? |
| chapter-11 | [SBP-B02-C11-D016-S](chapter-11/SBP-B02-C11-D016-S.sql) | solution | Where did the minutes go? |
| chapter-11 | [SBP-B02-C11-D017-X](chapter-11/SBP-B02-C11-D017-X.sql) | the query as given in the problem | Activities in June |
| chapter-11 | [SBP-B02-C11-D017-S](chapter-11/SBP-B02-C11-D017-S.sql) | solution | Activities in June |
| chapter-11 | [SBP-B02-C11-D018-X](chapter-11/SBP-B02-C11-D018-X.sql) | the query as given in the problem | Every pair, twice |
| chapter-11 | [SBP-B02-C11-D018-S](chapter-11/SBP-B02-C11-D018-S.sql) | solution | Every pair, twice |
| chapter-11 | [SBP-B02-C11-D019-X](chapter-11/SBP-B02-C11-D019-X.sql) | the query as given in the problem | Two departments, all the payroll |
| chapter-11 | [SBP-B02-C11-D019-S](chapter-11/SBP-B02-C11-D019-S.sql) | solution | Two departments, all the payroll |
| chapter-11 | [SBP-B02-C11-D019-T](chapter-11/SBP-B02-C11-D019-T.sql) | verification query (not printed; produces a number quoted in the text) | Two departments, all the payroll |
| chapter-11 | [SBP-B02-C11-D020-X](chapter-11/SBP-B02-C11-D020-X.sql) | the query as given in the problem | Ben's team is his bosses |
| chapter-11 | [SBP-B02-C11-D020-S](chapter-11/SBP-B02-C11-D020-S.sql) | solution | Ben's team is his bosses |
| chapter-11 | [SBP-B02-C11-D021-X](chapter-11/SBP-B02-C11-D021-X.sql) | the query as given in the problem | One department has a top earner |
| chapter-11 | [SBP-B02-C11-D021-S](chapter-11/SBP-B02-C11-D021-S.sql) | solution | One department has a top earner |
| chapter-11 | [SBP-B02-C11-D022-X](chapter-11/SBP-B02-C11-D022-X.sql) | the query as given in the problem | The average salary, twice wrong |
| chapter-11 | [SBP-B02-C11-D022-S](chapter-11/SBP-B02-C11-D022-S.sql) | solution | The average salary, twice wrong |
| chapter-11 | [SBP-B02-C11-D022-T](chapter-11/SBP-B02-C11-D022-T.sql) | additional step of the solution | The average salary, twice wrong |
| chapter-11 | [SBP-B02-C11-D023-X](chapter-11/SBP-B02-C11-D023-X.sql) | the query as given in the problem | Every won lead is worth the same |
| chapter-11 | [SBP-B02-C11-D023-S](chapter-11/SBP-B02-C11-D023-S.sql) | solution | Every won lead is worth the same |
| chapter-11 | [SBP-B02-C11-D023-T](chapter-11/SBP-B02-C11-D023-T.sql) | additional step of the solution | Every won lead is worth the same |
| chapter-11 | [SBP-B02-C11-D024-X](chapter-11/SBP-B02-C11-D024-X.sql) | the query as given in the problem | Month ends that aren't |
| chapter-11 | [SBP-B02-C11-D024-S](chapter-11/SBP-B02-C11-D024-S.sql) | solution | Month ends that aren't |
| chapter-11 | [SBP-B02-C11-D025-X](chapter-11/SBP-B02-C11-D025-X.sql) | the query as given in the problem | The dashboard in Tokyo |
| chapter-11 | [SBP-B02-C11-D025-S](chapter-11/SBP-B02-C11-D025-S.sql) | solution | The dashboard in Tokyo |
| chapter-11 | [SBP-B02-C11-D025-T](chapter-11/SBP-B02-C11-D025-T.sql) | verification query (not printed; produces a number quoted in the text) | The dashboard in Tokyo |
| chapter-11 | [SBP-B02-C11-D026-X](chapter-11/SBP-B02-C11-D026-X.sql) | the query as given in the problem | Thirty-four last touches |
| chapter-11 | [SBP-B02-C11-D026-S](chapter-11/SBP-B02-C11-D026-S.sql) | solution | Thirty-four last touches |
| chapter-11 | [SBP-B02-C11-D026-T](chapter-11/SBP-B02-C11-D026-T.sql) | verification query (not printed; produces a number quoted in the text) | Thirty-four last touches |
| chapter-11 | [SBP-B02-C11-D027-X](chapter-11/SBP-B02-C11-D027-X.sql) | the query as given in the problem | Payroll on New Year's Day, from the wrong end |
| chapter-11 | [SBP-B02-C11-D027-S](chapter-11/SBP-B02-C11-D027-S.sql) | solution | Payroll on New Year's Day, from the wrong end |
| chapter-11 | [SBP-B02-C11-D027-T](chapter-11/SBP-B02-C11-D027-T.sql) | verification query (not printed; produces a number quoted in the text) | Payroll on New Year's Day, from the wrong end |
| chapter-11 | [SBP-B02-C11-D028-X](chapter-11/SBP-B02-C11-D028-X.sql) | the query as given in the problem | The December cohort goes quiet |
| chapter-11 | [SBP-B02-C11-D028-S](chapter-11/SBP-B02-C11-D028-S.sql) | solution | The December cohort goes quiet |
| chapter-11 | [SBP-B02-C11-D029-X](chapter-11/SBP-B02-C11-D029-X.sql) | the query as given in the problem | Net revenue, three ways wrong |
| chapter-11 | [SBP-B02-C11-D029-S](chapter-11/SBP-B02-C11-D029-S.sql) | solution | Net revenue, three ways wrong |
| chapter-11 | [SBP-B02-C11-D030-X](chapter-11/SBP-B02-C11-D030-X.sql) | the query as given in the problem | Quota attainment for half the team |
| chapter-11 | [SBP-B02-C11-D030-S](chapter-11/SBP-B02-C11-D030-S.sql) | solution | Quota attainment for half the team |
| chapter-11 | [SBP-B02-C11-D030-T](chapter-11/SBP-B02-C11-D030-T.sql) | verification query (not printed; produces a number quoted in the text) | Quota attainment for half the team |
| chapter-12 | [SBP-B02-C12-E001-S](chapter-12/SBP-B02-C12-E001-S.sql) | solution | The Q4 rep scorecard |
| chapter-12 | [SBP-B02-C12-E001-X](chapter-12/SBP-B02-C12-E001-X.sql) | verification query (not printed; produces a number quoted in the text) | The Q4 rep scorecard |
| chapter-12 | [SBP-B02-C12-E002-S](chapter-12/SBP-B02-C12-E002-S.sql) | solution | The 48-hour rule |
| chapter-12 | [SBP-B02-C12-E002-X](chapter-12/SBP-B02-C12-E002-X.sql) | verification query (not printed; produces a number quoted in the text) | The 48-hour rule |
| chapter-12 | [SBP-B02-C12-E003-S](chapter-12/SBP-B02-C12-E003-S.sql) | solution | Close to the boss |
| chapter-12 | [SBP-B02-C12-E004-S](chapter-12/SBP-B02-C12-E004-S.sql) | solution | What the webinars brought in |
| chapter-12 | [SBP-B02-C12-E005-S](chapter-12/SBP-B02-C12-E005-S.sql) | solution | Is every order paid? |
| chapter-12 | [SBP-B02-C12-E006-S](chapter-12/SBP-B02-C12-E006-S.sql) | solution | Leave taken in Q1 |
| chapter-12 | [SBP-B02-C12-E006-X](chapter-12/SBP-B02-C12-E006-X.sql) | verification query (not printed; produces a number quoted in the text) | Leave taken in Q1 |
| chapter-12 | [SBP-B02-C12-E007-S](chapter-12/SBP-B02-C12-E007-S.sql) | solution | How far leads get |
| chapter-12 | [SBP-B02-C12-E008-S](chapter-12/SBP-B02-C12-E008-S.sql) | solution | The longest quiet stretch |
| chapter-12 | [SBP-B02-C12-E009-S](chapter-12/SBP-B02-C12-E009-S.sql) | solution | Routing the unassigned leads |
| chapter-12 | [SBP-B02-C12-E010-S](chapter-12/SBP-B02-C12-E010-S.sql) | solution | Proposing Q1 quotas |
| chapter-12 | [SBP-B02-C12-E010-X](chapter-12/SBP-B02-C12-E010-X.sql) | verification query (not printed; produces a number quoted in the text) | Proposing Q1 quotas |
| chapter-12 | [SBP-B02-C12-E011-S](chapter-12/SBP-B02-C12-E011-S.sql) | solution | Account health |
| chapter-12 | [SBP-B02-C12-E012-S](chapter-12/SBP-B02-C12-E012-S.sql) | solution | One person, four lists |
| chapter-12 | [SBP-B02-C12-E012-T](chapter-12/SBP-B02-C12-E012-T.sql) | additional step of the solution | One person, four lists |
| chapter-12 | [SBP-B02-C12-E012-X](chapter-12/SBP-B02-C12-E012-X.sql) | verification query (not printed; produces a number quoted in the text) | One person, four lists |
| chapter-12 | [SBP-B02-C12-E013-S](chapter-12/SBP-B02-C12-E013-S.sql) | solution | Same title, different pay |
| chapter-12 | [SBP-B02-C12-E014-S](chapter-12/SBP-B02-C12-E014-S.sql) | solution | What each customer is worth |
| chapter-12 | [SBP-B02-C12-E014-X](chapter-12/SBP-B02-C12-E014-X.sql) | verification query (not printed; produces a number quoted in the text) | What each customer is worth |
| chapter-12 | [SBP-B02-C12-E015-S](chapter-12/SBP-B02-C12-E015-S.sql) | solution | The monthly CRM report |
| chapter-12 | [SBP-B02-C12-E016-S](chapter-12/SBP-B02-C12-E016-S.sql) | solution | The Q4 pipeline waterfall |
| chapter-12 | [SBP-B02-C12-E017-S](chapter-12/SBP-B02-C12-E017-S.sql) | solution | Headcount movement, month by month |
| chapter-12 | [SBP-B02-C12-E018-S](chapter-12/SBP-B02-C12-E018-S.sql) | solution | Commission with a threshold |
| chapter-12 | [SBP-B02-C12-E018-T](chapter-12/SBP-B02-C12-E018-T.sql) | additional step of the solution | Commission with a threshold |
| chapter-12 | [SBP-B02-C12-E018-X](chapter-12/SBP-B02-C12-E018-X.sql) | verification query (not printed; produces a number quoted in the text) | Commission with a threshold |
| chapter-12 | [SBP-B02-C12-E019-S](chapter-12/SBP-B02-C12-E019-S.sql) | solution | Auditing the stage history |
| chapter-12 | [SBP-B02-C12-E020-S](chapter-12/SBP-B02-C12-E020-S.sql) | solution | What to reorder |
| chapter-12 | [SBP-B02-C12-E021-P](chapter-12/SBP-B02-C12-E021-P.sql) | additional step of the solution | Page two of the leaderboard |
| chapter-12 | [SBP-B02-C12-E021-S](chapter-12/SBP-B02-C12-E021-S.sql) | solution | Page two of the leaderboard |
| chapter-12 | [SBP-B02-C12-E022-S](chapter-12/SBP-B02-C12-E022-S.sql) | solution | A data-quality scorecard |
| chapter-12 | [SBP-B02-C12-E023-S](chapter-12/SBP-B02-C12-E023-S.sql) | solution | The cost of a pay floor |
| chapter-12 | [SBP-B02-C12-E023-T](chapter-12/SBP-B02-C12-E023-T.sql) | additional step of the solution | The cost of a pay floor |
| chapter-12 | [SBP-B02-C12-E023-X](chapter-12/SBP-B02-C12-E023-X.sql) | verification query (not printed; produces a number quoted in the text) | The cost of a pay floor |
| chapter-12 | [SBP-B02-C12-E024-S](chapter-12/SBP-B02-C12-E024-S.sql) | solution | The average day in Q4 |
| chapter-12 | [SBP-B02-C12-E025-X](chapter-12/SBP-B02-C12-E025-X.sql) | the query as given in the problem | Capstone: repair the Q4 operations report |
| chapter-12 | [SBP-B02-C12-E025-S](chapter-12/SBP-B02-C12-E025-S.sql) | solution | Capstone: repair the Q4 operations report |
| chapter-12 | [SBP-B02-C12-E025-E](chapter-12/SBP-B02-C12-E025-E.sql) | additional step of the solution | Capstone: repair the Q4 operations report |
