# Book 01 · SQL by Practice — companion files

Every query printed in the book is here as its own file, named by its stable ID.
IDs look like `SBP-B01-C03-E004`: book 01, chapter 3, exercise 4. `D` marks SQL Detective
tasks, `K` business cases and `X` worked examples. A suffix `-E1` is evidence shown in a
ticket; `-S1`, `-S2` are steps of a solution.

## Getting started

1. Install PostgreSQL 16 or later (the book was tested on 19.0 and 16).
2. Create a database with the C collation, so text sorts exactly as in the book:
   `psql -c "CREATE DATABASE northstar TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';"`
3. Load the data: `cd datasets/northstar/v1` then `psql -d northstar -f load.sql`.
4. Match the book's settings: `ALTER DATABASE northstar SET timezone TO 'UTC';` and, in psql,
   `\pset null NULL`.

Run any file with `psql -d northstar -f <file>`. Files from Chapters 14 and 15 change data;
reload the dataset afterward to start fresh.

`expected-results.json` holds the result every file produced on PostgreSQL 19.0 (PGlite 0.6.1)
and PostgreSQL 16. `../tools/check_book01.py` re-runs them all.

## Contents

| Chapter | ID | Kind | Title |
|---|---|---|---|
| appendix-a | [SBP-B01-A-X001](appendix-a/SBP-B01-A-X001.sql) | worked example | a setup check |
| chapter-01 | [SBP-B01-C01-X001](chapter-01/SBP-B01-C01-X001.sql) | worked example | The orders row for receipt 1001 |
| chapter-01 | [SBP-B01-C01-X004](chapter-01/SBP-B01-C01-X004.sql) | worked example | Current catalog prices for the two products |
| chapter-01 | [SBP-B01-C01-X005](chapter-01/SBP-B01-C01-X005.sql) | worked example | Two payment rows for one purchase (order 1003) |
| chapter-01 | [SBP-B01-C01-X006](chapter-01/SBP-B01-C01-X006.sql) | worked example | Two different customers with the same name |
| chapter-01 | [SBP-B01-C01-X007](chapter-01/SBP-B01-C01-X007.sql) | worked example | Every order that points to customer 1 |
| chapter-01 | [SBP-B01-C01-X008](chapter-01/SBP-B01-C01-X008.sql) | worked example | Result set: the lines of order 1001 |
| chapter-01 | [SBP-B01-C01-X009](chapter-01/SBP-B01-C01-X009.sql) | worked example | Result set with a calculated column |
| chapter-01 | [SBP-B01-C01-X010](chapter-01/SBP-B01-C01-X010.sql) | worked example | An empty result set |
| chapter-01 | [SBP-B01-C01-D001-E1](chapter-01/SBP-B01-C01-D001-E1.sql) | SQL Detective evidence | The January order count |
| chapter-01 | [SBP-B01-C01-D001-S1](chapter-01/SBP-B01-C01-D001-S1.sql) | SQL Detective | The January order count |
| chapter-02 | [SBP-B01-C02-X001](chapter-02/SBP-B01-C02-X001.sql) | worked example | join_demo_customers |
| chapter-02 | [SBP-B01-C02-X002](chapter-02/SBP-B01-C02-X002.sql) | worked example | join_demo_orders |
| chapter-02 | [SBP-B01-C02-X003](chapter-02/SBP-B01-C02-X003.sql) | worked example | a second customer 1 is refused |
| chapter-02 | [SBP-B01-C02-X004](chapter-02/SBP-B01-C02-X004.sql) | worked example | a missing key is refused |
| chapter-02 | [SBP-B01-C02-X005](chapter-02/SBP-B01-C02-X005.sql) | worked example | an order for a customer who doesn't exist |
| chapter-02 | [SBP-B01-C02-X006](chapter-02/SBP-B01-C02-X006.sql) | worked example | products 208 to 210 and their categories |
| chapter-02 | [SBP-B01-C02-X007](chapter-02/SBP-B01-C02-X007.sql) | worked example | inventory rows for the Chef Knife |
| chapter-02 | [SBP-B01-C02-D001-E1](chapter-02/SBP-B01-C02-D001-E1.sql) | SQL Detective evidence | The customer with too many orders |
| chapter-02 | [SBP-B01-C02-D002-E1](chapter-02/SBP-B01-C02-D002-E1.sql) | SQL Detective evidence | Which order is the order? |
| chapter-02 | [SBP-B01-C02-D001-S1](chapter-02/SBP-B01-C02-D001-S1.sql) | SQL Detective | The customer with too many orders |
| chapter-03 | [SBP-B01-C03-X001](chapter-03/SBP-B01-C03-X001.sql) | worked example | every category |
| chapter-03 | [SBP-B01-C03-X002](chapter-03/SBP-B01-C03-X002.sql) | worked example | the warehouses table |
| chapter-03 | [SBP-B01-C03-X003](chapter-03/SBP-B01-C03-X003.sql) | worked example | names and current prices |
| chapter-03 | [SBP-B01-C03-X004](chapter-03/SBP-B01-C03-X004.sql) | worked example | a misspelled column name |
| chapter-03 | [SBP-B01-C03-X005](chapter-03/SBP-B01-C03-X005.sql) | worked example | the same columns with friendlier names |
| chapter-03 | [SBP-B01-C03-X006](chapter-03/SBP-B01-C03-X006.sql) | worked example | a calculation without an alias |
| chapter-03 | [SBP-B01-C03-X007](chapter-03/SBP-B01-C03-X007.sql) | worked example | the same calculation, named |
| chapter-03 | [SBP-B01-C03-X008](chapter-03/SBP-B01-C03-X008.sql) | worked example | one category_id per product |
| chapter-03 | [SBP-B01-C03-X009](chapter-03/SBP-B01-C03-X009.sql) | worked example | each category_id once |
| chapter-03 | [SBP-B01-C03-X010](chapter-03/SBP-B01-C03-X010.sql) | worked example | distinct combinations of order and product |
| chapter-03 | [SBP-B01-C03-D001-E1](chapter-03/SBP-B01-C03-D001-E1.sql) | SQL Detective evidence | The catalog with too many prices |
| chapter-03 | [SBP-B01-C03-D002-E1](chapter-03/SBP-B01-C03-D002-E1.sql) | SQL Detective evidence | The duplicate customer |
| chapter-03 | [SBP-B01-C03-E001](chapter-03/SBP-B01-C03-E001.sql) | exercise solution | Every product |
| chapter-03 | [SBP-B01-C03-E002](chapter-03/SBP-B01-C03-E002.sql) | exercise solution | Product names |
| chapter-03 | [SBP-B01-C03-E003](chapter-03/SBP-B01-C03-E003.sql) | exercise solution | SKUs and prices |
| chapter-03 | [SBP-B01-C03-E004](chapter-03/SBP-B01-C03-E004.sql) | exercise solution | Product identifiers |
| chapter-03 | [SBP-B01-C03-E005](chapter-03/SBP-B01-C03-E005.sql) | exercise solution | Customer names |
| chapter-03 | [SBP-B01-C03-E006](chapter-03/SBP-B01-C03-E006.sql) | exercise solution | Order numbers |
| chapter-03 | [SBP-B01-C03-E007](chapter-03/SBP-B01-C03-E007.sql) | exercise solution | Catalog column names |
| chapter-03 | [SBP-B01-C03-E008](chapter-03/SBP-B01-C03-E008.sql) | exercise solution | Named line values |
| chapter-03 | [SBP-B01-C03-E009](chapter-03/SBP-B01-C03-E009.sql) | exercise solution | Categories in use |
| chapter-03 | [SBP-B01-C03-E010](chapter-03/SBP-B01-C03-E010.sql) | exercise solution | Order statuses |
| chapter-03 | [SBP-B01-C03-E011](chapter-03/SBP-B01-C03-E011.sql) | exercise solution | Predict, then check |
| chapter-03 | [SBP-B01-C03-E012](chapter-03/SBP-B01-C03-E012.sql) | exercise solution | A documented column set |
| chapter-03 | [SBP-B01-C03-D001-S1](chapter-03/SBP-B01-C03-D001-S1.sql) | SQL Detective | The catalog with too many prices |
| chapter-03 | [SBP-B01-C03-D002-S1](chapter-03/SBP-B01-C03-D002-S1.sql) | SQL Detective | The duplicate customer |
| chapter-03 | [SBP-B01-C03-K001-S1](chapter-03/SBP-B01-C03-K001-S1.sql) | case solution | Product catalog |
| chapter-03 | [SBP-B01-C03-K001-S2](chapter-03/SBP-B01-C03-K001-S2.sql) | case solution | Product catalog |
| chapter-04 | [SBP-B01-C04-X001](chapter-04/SBP-B01-C04-X001.sql) | worked example | four products with boundary prices |
| chapter-04 | [SBP-B01-C04-X002](chapter-04/SBP-B01-C04-X002.sql) | worked example | products priced over 100 |
| chapter-04 | [SBP-B01-C04-X003](chapter-04/SBP-B01-C04-X003.sql) | worked example | delivered orders |
| chapter-04 | [SBP-B01-C04-X004](chapter-04/SBP-B01-C04-X004.sql) | worked example | kitchen products over 100 |
| chapter-04 | [SBP-B01-C04-X005](chapter-04/SBP-B01-C04-X005.sql) | worked example | the first attempt (wrong) |
| chapter-04 | [SBP-B01-C04-X006](chapter-04/SBP-B01-C04-X006.sql) | worked example | the corrected query |
| chapter-04 | [SBP-B01-C04-X007](chapter-04/SBP-B01-C04-X007.sql) | worked example | orders that still need action |
| chapter-04 | [SBP-B01-C04-X008](chapter-04/SBP-B01-C04-X008.sql) | worked example | prices from 50 to 100, inclusive |
| chapter-04 | [SBP-B01-C04-X009](chapter-04/SBP-B01-C04-X009.sql) | worked example | SKUs that start with OFF- |
| chapter-04 | [SBP-B01-C04-X010](chapter-04/SBP-B01-C04-X010.sql) | worked example | products priced at 100 or less |
| chapter-04 | [SBP-B01-C04-X011](chapter-04/SBP-B01-C04-X011.sql) | worked example | comparing with NULL (wrong) |
| chapter-04 | [SBP-B01-C04-X012](chapter-04/SBP-B01-C04-X012.sql) | worked example | products with no price |
| chapter-04 | [SBP-B01-C04-X013](chapter-04/SBP-B01-C04-X013.sql) | worked example | everything not over 100, including unknown prices |
| chapter-04 | [SBP-B01-C04-D001-E1](chapter-04/SBP-B01-C04-D001-E1.sql) | SQL Detective evidence | The missing unpriced products |
| chapter-04 | [SBP-B01-C04-D003-E1](chapter-04/SBP-B01-C04-D003-E1.sql) | SQL Detective evidence | The range that lost its ends |
| chapter-04 | [SBP-B01-C04-E001](chapter-04/SBP-B01-C04-E001.sql) | exercise solution | Over 100 |
| chapter-04 | [SBP-B01-C04-E002](chapter-04/SBP-B01-C04-E002.sql) | exercise solution | Exactly 100 |
| chapter-04 | [SBP-B01-C04-E003](chapter-04/SBP-B01-C04-E003.sql) | exercise solution | 100 or more |
| chapter-04 | [SBP-B01-C04-E004](chapter-04/SBP-B01-C04-E004.sql) | exercise solution | A closed range |
| chapter-04 | [SBP-B01-C04-E005](chapter-04/SBP-B01-C04-E005.sql) | exercise solution | Shipped or delivered |
| chapter-04 | [SBP-B01-C04-E006](chapter-04/SBP-B01-C04-E006.sql) | exercise solution | Everything except canceled |
| chapter-04 | [SBP-B01-C04-E007](chapter-04/SBP-B01-C04-E007.sql) | exercise solution | Two conditions |
| chapter-04 | [SBP-B01-C04-E008](chapter-04/SBP-B01-C04-E008.sql) | exercise solution | Either category |
| chapter-04 | [SBP-B01-C04-E009](chapter-04/SBP-B01-C04-E009.sql) | exercise solution | Active and in range |
| chapter-04 | [SBP-B01-C04-E010](chapter-04/SBP-B01-C04-E010.sql) | exercise solution | Outdoor SKUs |
| chapter-04 | [SBP-B01-C04-E011](chapter-04/SBP-B01-C04-E011.sql) | exercise solution | Names ending in er |
| chapter-04 | [SBP-B01-C04-E012](chapter-04/SBP-B01-C04-E012.sql) | exercise solution | Unknown prices |
| chapter-04 | [SBP-B01-C04-E013](chapter-04/SBP-B01-C04-E013.sql) | exercise solution | Known prices |
| chapter-04 | [SBP-B01-C04-E014](chapter-04/SBP-B01-C04-E014.sql) | exercise solution | Unknown or under 40 |
| chapter-04 | [SBP-B01-C04-D001-S1](chapter-04/SBP-B01-C04-D001-S1.sql) | SQL Detective | The missing unpriced products |
| chapter-04 | [SBP-B01-C04-D002-S1](chapter-04/SBP-B01-C04-D002-S1.sql) | SQL Detective | The expensive kettle on the budget page |
| chapter-04 | [SBP-B01-C04-D003-S1](chapter-04/SBP-B01-C04-D003-S1.sql) | SQL Detective | The range that lost its ends |
| chapter-04 | [SBP-B01-C04-D004-S1](chapter-04/SBP-B01-C04-D004-S1.sql) | SQL Detective | The not-premium page |
| chapter-04 | [SBP-B01-C04-K001-S1](chapter-04/SBP-B01-C04-K001-S1.sql) | case solution | Order status |
| chapter-04 | [SBP-B01-C04-K001-S2](chapter-04/SBP-B01-C04-K001-S2.sql) | case solution | Order status |
| chapter-04 | [SBP-B01-C04-K001-S3](chapter-04/SBP-B01-C04-K001-S3.sql) | case solution | Order status |
| chapter-05 | [SBP-B01-C05-X001](chapter-05/SBP-B01-C05-X001.sql) | worked example | sorted by price, ascending |
| chapter-05 | [SBP-B01-C05-X002](chapter-05/SBP-B01-C05-X002.sql) | worked example | most expensive first |
| chapter-05 | [SBP-B01-C05-X003](chapter-05/SBP-B01-C05-X003.sql) | worked example | order lines by value, largest first |
| chapter-05 | [SBP-B01-C05-X004](chapter-05/SBP-B01-C05-X004.sql) | worked example | the same order, every time |
| chapter-05 | [SBP-B01-C05-X005](chapter-05/SBP-B01-C05-X005.sql) | worked example | NULL comes first in a descending sort |
| chapter-05 | [SBP-B01-C05-X006](chapter-05/SBP-B01-C05-X006.sql) | worked example | unknown prices moved to the end |
| chapter-05 | [SBP-B01-C05-X007](chapter-05/SBP-B01-C05-X007.sql) | worked example | the three most expensive products |
| chapter-05 | [SBP-B01-C05-X008](chapter-05/SBP-B01-C05-X008.sql) | worked example | page 3 of the catalog |
| chapter-05 | [SBP-B01-C05-X009](chapter-05/SBP-B01-C05-X009.sql) | worked example | page 1, before the new product |
| chapter-05 | [SBP-B01-C05-X010](chapter-05/SBP-B01-C05-X010.sql) | worked example | page 2, after a $40 product is added |
| chapter-05 | [SBP-B01-C05-E001](chapter-05/SBP-B01-C05-E001.sql) | exercise solution | Oldest orders first |
| chapter-05 | [SBP-B01-C05-E002](chapter-05/SBP-B01-C05-E002.sql) | exercise solution | Customers A to Z |
| chapter-05 | [SBP-B01-C05-E003](chapter-05/SBP-B01-C05-E003.sql) | exercise solution | Most expensive first |
| chapter-05 | [SBP-B01-C05-E004](chapter-05/SBP-B01-C05-E004.sql) | exercise solution | A stable price list |
| chapter-05 | [SBP-B01-C05-E005](chapter-05/SBP-B01-C05-E005.sql) | exercise solution | Top five |
| chapter-05 | [SBP-B01-C05-E006](chapter-05/SBP-B01-C05-E006.sql) | exercise solution | Cheapest five |
| chapter-05 | [SBP-B01-C05-E007](chapter-05/SBP-B01-C05-E007.sql) | exercise solution | Skip the first page |
| chapter-05 | [SBP-B01-C05-E008](chapter-05/SBP-B01-C05-E008.sql) | exercise solution | The second page of orders |
| chapter-05 | [SBP-B01-C05-E009](chapter-05/SBP-B01-C05-E009.sql) | exercise solution | By category, then price |
| chapter-05 | [SBP-B01-C05-E010](chapter-05/SBP-B01-C05-E010.sql) | exercise solution | Unknown prices last |
| chapter-05 | [SBP-B01-C05-D001-S1](chapter-05/SBP-B01-C05-D001-S1.sql) | SQL Detective | The featured product that keeps changing |
| chapter-05 | [SBP-B01-C05-D001-S2](chapter-05/SBP-B01-C05-D001-S2.sql) | SQL Detective | The featured product that keeps changing |
| chapter-05 | [SBP-B01-C05-D002-S1](chapter-05/SBP-B01-C05-D002-S1.sql) | SQL Detective | The product nobody saw |
| chapter-06 | [SBP-B01-C06-X001](chapter-06/SBP-B01-C06-X001.sql) | worked example | asking for types |
| chapter-06 | [SBP-B01-C06-X002](chapter-06/SBP-B01-C06-X002.sql) | worked example | sorting numbers stored as text |
| chapter-06 | [SBP-B01-C06-X003](chapter-06/SBP-B01-C06-X003.sql) | worked example | the same amounts, cast to numbers and sorted |
| chapter-06 | [SBP-B01-C06-X004](chapter-06/SBP-B01-C06-X004.sql) | worked example | text that isn't a number |
| chapter-06 | [SBP-B01-C06-X005](chapter-06/SBP-B01-C06-X005.sql) | worked example | comparing text with a number |
| chapter-06 | [SBP-B01-C06-X006](chapter-06/SBP-B01-C06-X006.sql) | worked example | raw sign-ups |
| chapter-06 | [SBP-B01-C06-X007](chapter-06/SBP-B01-C06-X007.sql) | worked example | names and emails, cleaned |
| chapter-06 | [SBP-B01-C06-X008](chapter-06/SBP-B01-C06-X008.sql) | worked example | || versus CONCAT with a NULL price |
| chapter-06 | [SBP-B01-C06-X009](chapter-06/SBP-B01-C06-X009.sql) | worked example | one moment, three calendars |
| chapter-06 | [SBP-B01-C06-X010](chapter-06/SBP-B01-C06-X010.sql) | worked example | January with BETWEEN (wrong) |
| chapter-06 | [SBP-B01-C06-X011](chapter-06/SBP-B01-C06-X011.sql) | worked example | January with a half-open range |
| chapter-06 | [SBP-B01-C06-X012](chapter-06/SBP-B01-C06-X012.sql) | worked example | ticket durations |
| chapter-06 | [SBP-B01-C06-X013](chapter-06/SBP-B01-C06-X013.sql) | worked example | approximate versus exact |
| chapter-06 | [SBP-B01-C06-X014](chapter-06/SBP-B01-C06-X014.sql) | worked example | exact tax, rounded only for display |
| chapter-06 | [SBP-B01-C06-D001-E1](chapter-06/SBP-B01-C06-D001-E1.sql) | SQL Detective evidence | Two parts, one code |
| chapter-06 | [SBP-B01-C06-D002-E1](chapter-06/SBP-B01-C06-D002-E1.sql) | SQL Detective evidence | The inflated January value |
| chapter-06 | [SBP-B01-C06-E001](chapter-06/SBP-B01-C06-E001.sql) | exercise solution | Amounts as numbers |
| chapter-06 | [SBP-B01-C06-E002](chapter-06/SBP-B01-C06-E002.sql) | exercise solution | A price label |
| chapter-06 | [SBP-B01-C06-E003](chapter-06/SBP-B01-C06-E003.sql) | exercise solution | Lowercase emails |
| chapter-06 | [SBP-B01-C06-E004](chapter-06/SBP-B01-C06-E004.sql) | exercise solution | Trimmed names |
| chapter-06 | [SBP-B01-C06-E005](chapter-06/SBP-B01-C06-E005.sql) | exercise solution | Name and SKU |
| chapter-06 | [SBP-B01-C06-E006](chapter-06/SBP-B01-C06-E006.sql) | exercise solution | Department codes |
| chapter-06 | [SBP-B01-C06-E007](chapter-06/SBP-B01-C06-E007.sql) | exercise solution | January's orders |
| chapter-06 | [SBP-B01-C06-E008](chapter-06/SBP-B01-C06-E008.sql) | exercise solution | One day exactly |
| chapter-06 | [SBP-B01-C06-E009](chapter-06/SBP-B01-C06-E009.sql) | exercise solution | Dates for the New York team |
| chapter-06 | [SBP-B01-C06-E010](chapter-06/SBP-B01-C06-E010.sql) | exercise solution | Exact tax |
| chapter-06 | [SBP-B01-C06-E011](chapter-06/SBP-B01-C06-E011.sql) | exercise solution | Tax for the receipt |
| chapter-06 | [SBP-B01-C06-D001-S1](chapter-06/SBP-B01-C06-D001-S1.sql) | SQL Detective | Two parts, one code |
| chapter-06 | [SBP-B01-C06-D003-S1](chapter-06/SBP-B01-C06-D003-S1.sql) | SQL Detective | The order that fell off January |
| chapter-07 | [SBP-B01-C07-X001](chapter-07/SBP-B01-C07-X001.sql) | worked example | how many orders exist |
| chapter-07 | [SBP-B01-C07-X002](chapter-07/SBP-B01-C07-X002.sql) | worked example | how many orders were delivered |
| chapter-07 | [SBP-B01-C07-X003](chapter-07/SBP-B01-C07-X003.sql) | worked example | three ways to count products |
| chapter-07 | [SBP-B01-C07-X004](chapter-07/SBP-B01-C07-X004.sql) | worked example | totals over every order line |
| chapter-07 | [SBP-B01-C07-X005](chapter-07/SBP-B01-C07-X005.sql) | worked example | the average price of priced products |
| chapter-07 | [SBP-B01-C07-X006](chapter-07/SBP-B01-C07-X006.sql) | worked example | aggregates over zero rows |
| chapter-07 | [SBP-B01-C07-X007](chapter-07/SBP-B01-C07-X007.sql) | worked example | turning a missing total into zero on purpose |
| chapter-07 | [SBP-B01-C07-X008](chapter-07/SBP-B01-C07-X008.sql) | worked example | orders per status |
| chapter-07 | [SBP-B01-C07-X009](chapter-07/SBP-B01-C07-X009.sql) | worked example | a column that's neither grouped nor aggregated |
| chapter-07 | [SBP-B01-C07-X010](chapter-07/SBP-B01-C07-X010.sql) | worked example | orders per customer and status |
| chapter-07 | [SBP-B01-C07-X011](chapter-07/SBP-B01-C07-X011.sql) | worked example | products per category |
| chapter-07 | [SBP-B01-C07-X012](chapter-07/SBP-B01-C07-X012.sql) | worked example | orders per month |
| chapter-07 | [SBP-B01-C07-D001-E1](chapter-07/SBP-B01-C07-D001-E1.sql) | SQL Detective evidence | Nine products or ten? |
| chapter-07 | [SBP-B01-C07-D002-E1](chapter-07/SBP-B01-C07-D002-E1.sql) | SQL Detective evidence | The blank net cash |
| chapter-07 | [SBP-B01-C07-D003-E1](chapter-07/SBP-B01-C07-D003-E1.sql) | SQL Detective evidence | The customer with four orders |
| chapter-07 | [SBP-B01-C07-D004-E1](chapter-07/SBP-B01-C07-D004-E1.sql) | SQL Detective evidence | The average of averages |
| chapter-07 | [SBP-B01-C07-E001](chapter-07/SBP-B01-C07-E001.sql) | exercise solution | Count the catalog |
| chapter-07 | [SBP-B01-C07-E002](chapter-07/SBP-B01-C07-E002.sql) | exercise solution | Count the priced products |
| chapter-07 | [SBP-B01-C07-E003](chapter-07/SBP-B01-C07-E003.sql) | exercise solution | Customers who ordered |
| chapter-07 | [SBP-B01-C07-E004](chapter-07/SBP-B01-C07-E004.sql) | exercise solution | Units sold |
| chapter-07 | [SBP-B01-C07-E005](chapter-07/SBP-B01-C07-E005.sql) | exercise solution | Value of all lines |
| chapter-07 | [SBP-B01-C07-E006](chapter-07/SBP-B01-C07-E006.sql) | exercise solution | Average catalog price |
| chapter-07 | [SBP-B01-C07-E007](chapter-07/SBP-B01-C07-E007.sql) | exercise solution | Cheapest known price |
| chapter-07 | [SBP-B01-C07-E008](chapter-07/SBP-B01-C07-E008.sql) | exercise solution | Highest known price |
| chapter-07 | [SBP-B01-C07-E009](chapter-07/SBP-B01-C07-E009.sql) | exercise solution | Payment attempts by status |
| chapter-07 | [SBP-B01-C07-E010](chapter-07/SBP-B01-C07-E010.sql) | exercise solution | Price range per category |
| chapter-07 | [SBP-B01-C07-E011](chapter-07/SBP-B01-C07-E011.sql) | exercise solution | Orders per customer |
| chapter-07 | [SBP-B01-C07-E012](chapter-07/SBP-B01-C07-E012.sql) | exercise solution | Nothing to count |
| chapter-07 | [SBP-B01-C07-D001-S1](chapter-07/SBP-B01-C07-D001-S1.sql) | SQL Detective | Nine products or ten? |
| chapter-07 | [SBP-B01-C07-D002-S1](chapter-07/SBP-B01-C07-D002-S1.sql) | SQL Detective | The blank net cash |
| chapter-07 | [SBP-B01-C07-D003-S1](chapter-07/SBP-B01-C07-D003-S1.sql) | SQL Detective | The customer with four orders |
| chapter-07 | [SBP-B01-C07-D004-S1](chapter-07/SBP-B01-C07-D004-S1.sql) | SQL Detective | The average of averages |
| chapter-07 | [SBP-B01-C07-K001-S1](chapter-07/SBP-B01-C07-K001-S1.sql) | case solution | Weekly sales |
| chapter-07 | [SBP-B01-C07-K001-S2](chapter-07/SBP-B01-C07-K001-S2.sql) | case solution | Weekly sales |
| chapter-08 | [SBP-B01-C08-X001](chapter-08/SBP-B01-C08-X001.sql) | worked example | an aggregate in WHERE |
| chapter-08 | [SBP-B01-C08-X002](chapter-08/SBP-B01-C08-X002.sql) | worked example | statuses with more than one order |
| chapter-08 | [SBP-B01-C08-X003](chapter-08/SBP-B01-C08-X003.sql) | worked example | categories with three or more active products |
| chapter-08 | [SBP-B01-C08-X004](chapter-08/SBP-B01-C08-X004.sql) | worked example | price bands |
| chapter-08 | [SBP-B01-C08-X005](chapter-08/SBP-B01-C08-X005.sql) | worked example | price bands with NULL handled first |
| chapter-08 | [SBP-B01-C08-X006](chapter-08/SBP-B01-C08-X006.sql) | worked example | all orders and canceled orders per customer |
| chapter-08 | [SBP-B01-C08-X007](chapter-08/SBP-B01-C08-X007.sql) | worked example | a rate computed three ways |
| chapter-08 | [SBP-B01-C08-D001-E1](chapter-08/SBP-B01-C08-D001-E1.sql) | SQL Detective evidence | The filter that wouldn't run |
| chapter-08 | [SBP-B01-C08-D002-E1](chapter-08/SBP-B01-C08-D002-E1.sql) | SQL Detective evidence | The disappearing discount base |
| chapter-08 | [SBP-B01-C08-D003-E1](chapter-08/SBP-B01-C08-D003-E1.sql) | SQL Detective evidence | Every payment is a success |
| chapter-08 | [SBP-B01-C08-E001](chapter-08/SBP-B01-C08-E001.sql) | exercise solution | Busy statuses |
| chapter-08 | [SBP-B01-C08-E002](chapter-08/SBP-B01-C08-E002.sql) | exercise solution | Counting without the canceled |
| chapter-08 | [SBP-B01-C08-E003](chapter-08/SBP-B01-C08-E003.sql) | exercise solution | Large orders |
| chapter-08 | [SBP-B01-C08-E004](chapter-08/SBP-B01-C08-E004.sql) | exercise solution | WHERE and HAVING together |
| chapter-08 | [SBP-B01-C08-E005](chapter-08/SBP-B01-C08-E005.sql) | exercise solution | Quantity labels |
| chapter-08 | [SBP-B01-C08-E006](chapter-08/SBP-B01-C08-E006.sql) | exercise solution | Unknown prices labeled |
| chapter-08 | [SBP-B01-C08-E007](chapter-08/SBP-B01-C08-E007.sql) | exercise solution | Paid orders per customer |
| chapter-08 | [SBP-B01-C08-E008](chapter-08/SBP-B01-C08-E008.sql) | exercise solution | Canceled orders per month |
| chapter-08 | [SBP-B01-C08-E009](chapter-08/SBP-B01-C08-E009.sql) | exercise solution | Big-ticket value per order |
| chapter-08 | [SBP-B01-C08-E010](chapter-08/SBP-B01-C08-E010.sql) | exercise solution | Products per price band |
| chapter-08 | [SBP-B01-C08-E011](chapter-08/SBP-B01-C08-E011.sql) | exercise solution | Premium products per category |
| chapter-08 | [SBP-B01-C08-D001-S1](chapter-08/SBP-B01-C08-D001-S1.sql) | SQL Detective | The filter that wouldn't run |
| chapter-08 | [SBP-B01-C08-D002-S1](chapter-08/SBP-B01-C08-D002-S1.sql) | SQL Detective | The disappearing discount base |
| chapter-08 | [SBP-B01-C08-D003-S1](chapter-08/SBP-B01-C08-D003-S1.sql) | SQL Detective | Every payment is a success |
| chapter-08 | [SBP-B01-C08-K001-S1](chapter-08/SBP-B01-C08-K001-S1.sql) | case solution | Category performance |
| chapter-09 | [SBP-B01-C09-X001](chapter-09/SBP-B01-C09-X001.sql) | worked example | join_demo_customers |
| chapter-09 | [SBP-B01-C09-X002](chapter-09/SBP-B01-C09-X002.sql) | worked example | join_demo_orders |
| chapter-09 | [SBP-B01-C09-X003](chapter-09/SBP-B01-C09-X003.sql) | worked example | customers joined to their orders |
| chapter-09 | [SBP-B01-C09-X004](chapter-09/SBP-B01-C09-X004.sql) | worked example | customer_id without a table |
| chapter-09 | [SBP-B01-C09-X005](chapter-09/SBP-B01-C09-X005.sql) | worked example | every customer, with orders where they exist |
| chapter-09 | [SBP-B01-C09-X006](chapter-09/SBP-B01-C09-X006.sql) | worked example | customers with no orders |
| chapter-09 | [SBP-B01-C09-X007](chapter-09/SBP-B01-C09-X007.sql) | worked example | amount condition in ON |
| chapter-09 | [SBP-B01-C09-X008](chapter-09/SBP-B01-C09-X008.sql) | worked example | amount condition in WHERE |
| chapter-09 | [SBP-B01-C09-X009](chapter-09/SBP-B01-C09-X009.sql) | worked example | spring and summer campaigns side by side |
| chapter-09 | [SBP-B01-C09-X010](chapter-09/SBP-B01-C09-X010.sql) | worked example | customers and their orders |
| chapter-09 | [SBP-B01-C09-D001-E1](chapter-09/SBP-B01-C09-D001-E1.sql) | SQL Detective evidence | Nobody has ordered anything |
| chapter-09 | [SBP-B01-C09-D002-E1](chapter-09/SBP-B01-C09-D002-E1.sql) | SQL Detective evidence | The disappearing customers |
| chapter-09 | [SBP-B01-C09-D003-E1](chapter-09/SBP-B01-C09-D003-E1.sql) | SQL Detective evidence | Twelve customers |
| chapter-09 | [SBP-B01-C09-E001](chapter-09/SBP-B01-C09-E001.sql) | exercise solution | Orders with customer names |
| chapter-09 | [SBP-B01-C09-E002](chapter-09/SBP-B01-C09-E002.sql) | exercise solution | Every customer, with or without orders |
| chapter-09 | [SBP-B01-C09-E003](chapter-09/SBP-B01-C09-E003.sql) | exercise solution | Matched demo orders |
| chapter-09 | [SBP-B01-C09-E004](chapter-09/SBP-B01-C09-E004.sql) | exercise solution | Products with category names |
| chapter-09 | [SBP-B01-C09-E005](chapter-09/SBP-B01-C09-E005.sql) | exercise solution | Keep the uncategorized product |
| chapter-09 | [SBP-B01-C09-E006](chapter-09/SBP-B01-C09-E006.sql) | exercise solution | Predict the inner join |
| chapter-09 | [SBP-B01-C09-E007](chapter-09/SBP-B01-C09-E007.sql) | exercise solution | Customers who never ordered |
| chapter-09 | [SBP-B01-C09-E008](chapter-09/SBP-B01-C09-E008.sql) | exercise solution | Every demo customer, large orders only |
| chapter-09 | [SBP-B01-C09-E009](chapter-09/SBP-B01-C09-E009.sql) | exercise solution | ON versus WHERE |
| chapter-09 | [SBP-B01-C09-E010](chapter-09/SBP-B01-C09-E010.sql) | exercise solution | Turn a right join around |
| chapter-09 | [SBP-B01-C09-E011](chapter-09/SBP-B01-C09-E011.sql) | exercise solution | Who got which campaign |
| chapter-09 | [SBP-B01-C09-E012](chapter-09/SBP-B01-C09-E012.sql) | exercise solution | Products per category, including empty ones |
| chapter-09 | [SBP-B01-C09-D001-S1](chapter-09/SBP-B01-C09-D001-S1.sql) | SQL Detective | Nobody has ordered anything |
| chapter-09 | [SBP-B01-C09-D002-S1](chapter-09/SBP-B01-C09-D002-S1.sql) | SQL Detective | The disappearing customers |
| chapter-09 | [SBP-B01-C09-D003-S1](chapter-09/SBP-B01-C09-D003-S1.sql) | SQL Detective | Twelve customers |
| chapter-09 | [SBP-B01-C09-K001-S1](chapter-09/SBP-B01-C09-K001-S1.sql) | case solution | Unfulfilled orders |
| chapter-10 | [SBP-B01-C10-X001](chapter-10/SBP-B01-C10-X001.sql) | worked example | lines with product and category names |
| chapter-10 | [SBP-B01-C10-X002](chapter-10/SBP-B01-C10-X002.sql) | worked example | order 1010 joined to its lines and its payments |
| chapter-10 | [SBP-B01-C10-X003](chapter-10/SBP-B01-C10-X003.sql) | worked example | the doubled totals |
| chapter-10 | [SBP-B01-C10-X004](chapter-10/SBP-B01-C10-X004.sql) | worked example | lines, payments and joined rows per order |
| chapter-10 | [SBP-B01-C10-X005](chapter-10/SBP-B01-C10-X005.sql) | worked example | line value per order |
| chapter-10 | [SBP-B01-C10-X006](chapter-10/SBP-B01-C10-X006.sql) | worked example | successful payments per order |
| chapter-10 | [SBP-B01-C10-X007](chapter-10/SBP-B01-C10-X007.sql) | worked example | independent summaries, joined at order grain |
| chapter-10 | [SBP-B01-C10-X008](chapter-10/SBP-B01-C10-X008.sql) | worked example | the summary total equals the source total |
| chapter-10 | [SBP-B01-C10-D001-E1](chapter-10/SBP-B01-C10-D001-E1.sql) | SQL Detective evidence | The $325 order |
| chapter-10 | [SBP-B01-C10-D002-E1](chapter-10/SBP-B01-C10-D002-E1.sql) | SQL Detective evidence | The $200 that vanished |
| chapter-10 | [SBP-B01-C10-D003-E1](chapter-10/SBP-B01-C10-D003-E1.sql) | SQL Detective evidence | Support makes revenue go up |
| chapter-10 | [SBP-B01-C10-D004-E1](chapter-10/SBP-B01-C10-D004-E1.sql) | SQL Detective evidence | Alice's six orders |
| chapter-10 | [SBP-B01-C10-D005-E1](chapter-10/SBP-B01-C10-D005-E1.sql) | SQL Detective evidence | The missing pending orders |
| chapter-10 | [SBP-B01-C10-E001](chapter-10/SBP-B01-C10-E001.sql) | exercise solution | Lines with customer names |
| chapter-10 | [SBP-B01-C10-E002](chapter-10/SBP-B01-C10-E002.sql) | exercise solution | Lines with product and category |
| chapter-10 | [SBP-B01-C10-E003](chapter-10/SBP-B01-C10-E003.sql) | exercise solution | Payments with order status |
| chapter-10 | [SBP-B01-C10-E004](chapter-10/SBP-B01-C10-E004.sql) | exercise solution | Refunds back to the customer |
| chapter-10 | [SBP-B01-C10-E005](chapter-10/SBP-B01-C10-E005.sql) | exercise solution | Orders with several lines |
| chapter-10 | [SBP-B01-C10-E006](chapter-10/SBP-B01-C10-E006.sql) | exercise solution | Order value with the customer |
| chapter-10 | [SBP-B01-C10-E007](chapter-10/SBP-B01-C10-E007.sql) | exercise solution | Collected per order |
| chapter-10 | [SBP-B01-C10-E008](chapter-10/SBP-B01-C10-E008.sql) | exercise solution | Predict the joined row count |
| chapter-10 | [SBP-B01-C10-E009](chapter-10/SBP-B01-C10-E009.sql) | exercise solution | Find the fanned-out orders |
| chapter-10 | [SBP-B01-C10-E010](chapter-10/SBP-B01-C10-E010.sql) | exercise solution | Line value per customer |
| chapter-10 | [SBP-B01-C10-E011](chapter-10/SBP-B01-C10-E011.sql) | exercise solution | Tickets per customer |
| chapter-10 | [SBP-B01-C10-E012](chapter-10/SBP-B01-C10-E012.sql) | exercise solution | Lines and payments side by side |
| chapter-10 | [SBP-B01-C10-E013](chapter-10/SBP-B01-C10-E013.sql) | exercise solution | Orders that don't balance |
| chapter-10 | [SBP-B01-C10-D001-S1](chapter-10/SBP-B01-C10-D001-S1.sql) | SQL Detective | The $325 order |
| chapter-10 | [SBP-B01-C10-D003-S1](chapter-10/SBP-B01-C10-D003-S1.sql) | SQL Detective | Support makes revenue go up |
| chapter-10 | [SBP-B01-C10-D004-S1](chapter-10/SBP-B01-C10-D004-S1.sql) | SQL Detective | Alice's six orders |
| chapter-10 | [SBP-B01-C10-D005-S1](chapter-10/SBP-B01-C10-D005-S1.sql) | SQL Detective | The missing pending orders |
| chapter-10 | [SBP-B01-C10-K001-S1](chapter-10/SBP-B01-C10-K001-S1.sql) | case solution | Support workload |
| chapter-11 | [SBP-B01-C11-X001](chapter-11/SBP-B01-C11-X001.sql) | worked example | products priced above average |
| chapter-11 | [SBP-B01-C11-X002](chapter-11/SBP-B01-C11-X002.sql) | worked example | each price compared with the average |
| chapter-11 | [SBP-B01-C11-X003](chapter-11/SBP-B01-C11-X003.sql) | worked example | a scalar subquery that returns several rows |
| chapter-11 | [SBP-B01-C11-X004](chapter-11/SBP-B01-C11-X004.sql) | worked example | customers whose id appears in orders |
| chapter-11 | [SBP-B01-C11-X005](chapter-11/SBP-B01-C11-X005.sql) | worked example | customers with two or more orders |
| chapter-11 | [SBP-B01-C11-X006](chapter-11/SBP-B01-C11-X006.sql) | worked example | orders that have a successful payment |
| chapter-11 | [SBP-B01-C11-X007](chapter-11/SBP-B01-C11-X007.sql) | worked example | customers with no orders |
| chapter-11 | [SBP-B01-C11-X008](chapter-11/SBP-B01-C11-X008.sql) | worked example | email_optouts |
| chapter-11 | [SBP-B01-C11-X009](chapter-11/SBP-B01-C11-X009.sql) | worked example | NOT IN with a NULL in the list (wrong) |
| chapter-11 | [SBP-B01-C11-X010](chapter-11/SBP-B01-C11-X010.sql) | worked example | the same question with NOT EXISTS |
| chapter-11 | [SBP-B01-C11-D001-E1](chapter-11/SBP-B01-C11-D001-E1.sql) | SQL Detective evidence | The empty email list |
| chapter-11 | [SBP-B01-C11-D002-E1](chapter-11/SBP-B01-C11-D002-E1.sql) | SQL Detective evidence | The query that wanted one order |
| chapter-11 | [SBP-B01-C11-D003-E1](chapter-11/SBP-B01-C11-D003-E1.sql) | SQL Detective evidence | Everyone canceled |
| chapter-11 | [SBP-B01-C11-E001](chapter-11/SBP-B01-C11-E001.sql) | exercise solution | Above the average price |
| chapter-11 | [SBP-B01-C11-E002](chapter-11/SBP-B01-C11-E002.sql) | exercise solution | Customers who have ordered |
| chapter-11 | [SBP-B01-C11-E003](chapter-11/SBP-B01-C11-E003.sql) | exercise solution | Customers who haven't ordered |
| chapter-11 | [SBP-B01-C11-E004](chapter-11/SBP-B01-C11-E004.sql) | exercise solution | Above-average demo orders |
| chapter-11 | [SBP-B01-C11-E005](chapter-11/SBP-B01-C11-E005.sql) | exercise solution | Distance from the average |
| chapter-11 | [SBP-B01-C11-E006](chapter-11/SBP-B01-C11-E006.sql) | exercise solution | Products that have sold |
| chapter-11 | [SBP-B01-C11-E007](chapter-11/SBP-B01-C11-E007.sql) | exercise solution | See the trap for yourself |
| chapter-11 | [SBP-B01-C11-E008](chapter-11/SBP-B01-C11-E008.sql) | exercise solution | The safe opt-out filter |
| chapter-11 | [SBP-B01-C11-E009](chapter-11/SBP-B01-C11-E009.sql) | exercise solution | Products in pricier categories |
| chapter-11 | [SBP-B01-C11-E010](chapter-11/SBP-B01-C11-E010.sql) | exercise solution | Orders with money in |
| chapter-11 | [SBP-B01-C11-E011](chapter-11/SBP-B01-C11-E011.sql) | exercise solution | Customers with two or more orders |
| chapter-11 | [SBP-B01-C11-D001-S1](chapter-11/SBP-B01-C11-D001-S1.sql) | SQL Detective | The empty email list |
| chapter-11 | [SBP-B01-C11-D002-S1](chapter-11/SBP-B01-C11-D002-S1.sql) | SQL Detective | The query that wanted one order |
| chapter-11 | [SBP-B01-C11-D002-S2](chapter-11/SBP-B01-C11-D002-S2.sql) | SQL Detective | The query that wanted one order |
| chapter-11 | [SBP-B01-C11-D003-S1](chapter-11/SBP-B01-C11-D003-S1.sql) | SQL Detective | Everyone canceled |
| chapter-11 | [SBP-B01-C11-K001-S1](chapter-11/SBP-B01-C11-K001-S1.sql) | case solution | Repeat customers |
| chapter-12 | [SBP-B01-C12-X001](chapter-12/SBP-B01-C12-X001.sql) | worked example | spring_campaign |
| chapter-12 | [SBP-B01-C12-X002](chapter-12/SBP-B01-C12-X002.sql) | worked example | summer_campaign |
| chapter-12 | [SBP-B01-C12-X003](chapter-12/SBP-B01-C12-X003.sql) | worked example | every email sent, both campaigns |
| chapter-12 | [SBP-B01-C12-X004](chapter-12/SBP-B01-C12-X004.sql) | worked example | every address we emailed, once each |
| chapter-12 | [SBP-B01-C12-X005](chapter-12/SBP-B01-C12-X005.sql) | worked example | addresses in both campaigns |
| chapter-12 | [SBP-B01-C12-X006](chapter-12/SBP-B01-C12-X006.sql) | worked example | spring, but not summer |
| chapter-12 | [SBP-B01-C12-X007](chapter-12/SBP-B01-C12-X007.sql) | worked example | EXCEPT ALL: sends without a matching summer send |
| chapter-12 | [SBP-B01-C12-X008](chapter-12/SBP-B01-C12-X008.sql) | worked example | mismatched column types |
| chapter-12 | [SBP-B01-C12-X009](chapter-12/SBP-B01-C12-X009.sql) | worked example | a combined contact list with its source |
| chapter-12 | [SBP-B01-C12-D001-E1](chapter-12/SBP-B01-C12-D001-E1.sql) | SQL Detective evidence | Seven emails sent |
| chapter-12 | [SBP-B01-C12-D002-E1](chapter-12/SBP-B01-C12-D002-E1.sql) | SQL Detective evidence | The wrong new contacts |
| chapter-12 | [SBP-B01-C12-E001](chapter-12/SBP-B01-C12-E001.sql) | exercise solution | Every send |
| chapter-12 | [SBP-B01-C12-E002](chapter-12/SBP-B01-C12-E002.sql) | exercise solution | Every address once |
| chapter-12 | [SBP-B01-C12-E003](chapter-12/SBP-B01-C12-E003.sql) | exercise solution | Both campaigns |
| chapter-12 | [SBP-B01-C12-E004](chapter-12/SBP-B01-C12-E004.sql) | exercise solution | Spring only |
| chapter-12 | [SBP-B01-C12-E005](chapter-12/SBP-B01-C12-E005.sql) | exercise solution | Count both ways |
| chapter-12 | [SBP-B01-C12-E006](chapter-12/SBP-B01-C12-E006.sql) | exercise solution | Labeled contacts |
| chapter-12 | [SBP-B01-C12-E007](chapter-12/SBP-B01-C12-E007.sql) | exercise solution | A sorted union |
| chapter-12 | [SBP-B01-C12-E008](chapter-12/SBP-B01-C12-E008.sql) | exercise solution | Counting copies |
| chapter-12 | [SBP-B01-C12-D001-S1](chapter-12/SBP-B01-C12-D001-S1.sql) | SQL Detective | Seven emails sent |
| chapter-12 | [SBP-B01-C12-D002-S1](chapter-12/SBP-B01-C12-D002-S1.sql) | SQL Detective | The wrong new contacts |
| chapter-13 | [SBP-B01-C13-X001](chapter-13/SBP-B01-C13-X001.sql) | worked example | order values above $150, as a named step |
| chapter-13 | [SBP-B01-C13-X002](chapter-13/SBP-B01-C13-X002.sql) | worked example | the reconciliation report as three named steps |
| chapter-13 | [SBP-B01-C13-X003](chapter-13/SBP-B01-C13-X003.sql) | worked example | orders numbered by time |
| chapter-13 | [SBP-B01-C13-X004](chapter-13/SBP-B01-C13-X004.sql) | worked example | each customer's orders, numbered from 1 |
| chapter-13 | [SBP-B01-C13-X005](chapter-13/SBP-B01-C13-X005.sql) | worked example | each customer's first order |
| chapter-13 | [SBP-B01-C13-X006](chapter-13/SBP-B01-C13-X006.sql) | worked example | three ways to number a tie |
| chapter-13 | [SBP-B01-C13-X007](chapter-13/SBP-B01-C13-X007.sql) | worked example | each order beside its customer's total |
| chapter-13 | [SBP-B01-C13-X008](chapter-13/SBP-B01-C13-X008.sql) | worked example | running total of cash collected |
| chapter-13 | [SBP-B01-C13-X009](chapter-13/SBP-B01-C13-X009.sql) | worked example | running total by date with the default frame |
| chapter-13 | [SBP-B01-C13-D001-E1](chapter-13/SBP-B01-C13-D001-E1.sql) | SQL Detective evidence | The missing desk lamp |
| chapter-13 | [SBP-B01-C13-D004-E1](chapter-13/SBP-B01-C13-D004-E1.sql) | SQL Detective evidence | Every order is 100 percent |
| chapter-13 | [SBP-B01-C13-D005-E1](chapter-13/SBP-B01-C13-D005-E1.sql) | SQL Detective evidence | The tidy CTE that fanned out |
| chapter-13 | [SBP-B01-C13-E001](chapter-13/SBP-B01-C13-E001.sql) | exercise solution | A first CTE |
| chapter-13 | [SBP-B01-C13-E002](chapter-13/SBP-B01-C13-E002.sql) | exercise solution | Two steps |
| chapter-13 | [SBP-B01-C13-E003](chapter-13/SBP-B01-C13-E003.sql) | exercise solution | Line totals step |
| chapter-13 | [SBP-B01-C13-E004](chapter-13/SBP-B01-C13-E004.sql) | exercise solution | Payments step |
| chapter-13 | [SBP-B01-C13-E005](chapter-13/SBP-B01-C13-E005.sql) | exercise solution | Join the steps |
| chapter-13 | [SBP-B01-C13-E006](chapter-13/SBP-B01-C13-E006.sql) | exercise solution | Rank by price |
| chapter-13 | [SBP-B01-C13-E007](chapter-13/SBP-B01-C13-E007.sql) | exercise solution | Rank within category |
| chapter-13 | [SBP-B01-C13-E008](chapter-13/SBP-B01-C13-E008.sql) | exercise solution | RANK versus DENSE_RANK |
| chapter-13 | [SBP-B01-C13-E009](chapter-13/SBP-B01-C13-E009.sql) | exercise solution | Number each customer's orders |
| chapter-13 | [SBP-B01-C13-E010](chapter-13/SBP-B01-C13-E010.sql) | exercise solution | Latest order per customer |
| chapter-13 | [SBP-B01-C13-E011](chapter-13/SBP-B01-C13-E011.sql) | exercise solution | Running cash |
| chapter-13 | [SBP-B01-C13-E012](chapter-13/SBP-B01-C13-E012.sql) | exercise solution | Share of the customer's total |
| chapter-13 | [SBP-B01-C13-E013](chapter-13/SBP-B01-C13-E013.sql) | exercise solution | A running total by date, done right |
| chapter-13 | [SBP-B01-C13-D001-S1](chapter-13/SBP-B01-C13-D001-S1.sql) | SQL Detective | The missing desk lamp |
| chapter-13 | [SBP-B01-C13-D004-S1](chapter-13/SBP-B01-C13-D004-S1.sql) | SQL Detective | Every order is 100 percent |
| chapter-13 | [SBP-B01-C13-D005-S1](chapter-13/SBP-B01-C13-D005-S1.sql) | SQL Detective | The tidy CTE that fanned out |
| chapter-13 | [SBP-B01-C13-K001-S1](chapter-13/SBP-B01-C13-K001-S1.sql) | case solution | Customer segmentation |
| chapter-14 | [SBP-B01-C14-X001](chapter-14/SBP-B01-C14-X001.sql) | worked example | CREATE TABLE scratch_products |
| chapter-14 | [SBP-B01-C14-X002](chapter-14/SBP-B01-C14-X002.sql) | worked example | the new table's columns |
| chapter-14 | [SBP-B01-C14-X003](chapter-14/SBP-B01-C14-X003.sql) | worked example | four products added |
| chapter-14 | [SBP-B01-C14-X004](chapter-14/SBP-B01-C14-X004.sql) | worked example | (a) a repeated key |
| chapter-14 | [SBP-B01-C14-X005](chapter-14/SBP-B01-C14-X005.sql) | worked example | (b) a negative price |
| chapter-14 | [SBP-B01-C14-X006](chapter-14/SBP-B01-C14-X006.sql) | worked example | (c) no name |
| chapter-14 | [SBP-B01-C14-X007](chapter-14/SBP-B01-C14-X007.sql) | worked example | preview: the rows the update will touch |
| chapter-14 | [SBP-B01-C14-X008](chapter-14/SBP-B01-C14-X008.sql) | worked example | the update, with the changed rows returned |
| chapter-14 | [SBP-B01-C14-X009](chapter-14/SBP-B01-C14-X009.sql) | worked example | delete the inactive products |
| chapter-14 | [SBP-B01-C14-X010](chapter-14/SBP-B01-C14-X010.sql) | worked example | the rows that remain |
| chapter-14 | [SBP-B01-C14-D001-E1](chapter-14/SBP-B01-C14-D001-E1.sql) | SQL Detective evidence | Every price went up |
| chapter-14 | [SBP-B01-C14-D002-E1](chapter-14/SBP-B01-C14-D002-E1.sql) | SQL Detective evidence | The cleanup that could take too much |
| chapter-14 | [SBP-B01-C14-D003-E1](chapter-14/SBP-B01-C14-D003-E1.sql) | SQL Detective evidence | The negative refund |
| chapter-14 | [SBP-B01-C14-E001-S0](chapter-14/SBP-B01-C14-E001-S0.sql) | exercise solution | Create a scratch catalog |
| chapter-14 | [SBP-B01-C14-E001](chapter-14/SBP-B01-C14-E001.sql) | exercise solution | Create a scratch catalog |
| chapter-14 | [SBP-B01-C14-E002](chapter-14/SBP-B01-C14-E002.sql) | exercise solution | One row |
| chapter-14 | [SBP-B01-C14-E003](chapter-14/SBP-B01-C14-E003.sql) | exercise solution | Several rows |
| chapter-14 | [SBP-B01-C14-E004](chapter-14/SBP-B01-C14-E004.sql) | exercise solution | Refused: the key |
| chapter-14 | [SBP-B01-C14-E005-S0](chapter-14/SBP-B01-C14-E005-S0.sql) | exercise solution | Refused: the parent |
| chapter-14 | [SBP-B01-C14-E005](chapter-14/SBP-B01-C14-E005.sql) | exercise solution | Refused: the parent |
| chapter-14 | [SBP-B01-C14-E006-S0](chapter-14/SBP-B01-C14-E006-S0.sql) | exercise solution | A new rule |
| chapter-14 | [SBP-B01-C14-E006](chapter-14/SBP-B01-C14-E006.sql) | exercise solution | A new rule |
| chapter-14 | [SBP-B01-C14-E007](chapter-14/SBP-B01-C14-E007.sql) | exercise solution | Preview a change |
| chapter-14 | [SBP-B01-C14-E008](chapter-14/SBP-B01-C14-E008.sql) | exercise solution | Mark them out of stock |
| chapter-14 | [SBP-B01-C14-E009](chapter-14/SBP-B01-C14-E009.sql) | exercise solution | Remove them |
| chapter-14 | [SBP-B01-C14-E010](chapter-14/SBP-B01-C14-E010.sql) | exercise solution | Check what survived |
| chapter-14 | [SBP-B01-C14-D001-S1](chapter-14/SBP-B01-C14-D001-S1.sql) | SQL Detective | Every price went up |
| chapter-14 | [SBP-B01-C14-D002-S1](chapter-14/SBP-B01-C14-D002-S1.sql) | SQL Detective | The cleanup that could take too much |
| chapter-14 | [SBP-B01-C14-D003-S0](chapter-14/SBP-B01-C14-D003-S0.sql) | SQL Detective | The negative refund |
| chapter-14 | [SBP-B01-C14-D003-S1](chapter-14/SBP-B01-C14-D003-S1.sql) | SQL Detective | The negative refund |
| chapter-15 | [SBP-B01-C15-X001](chapter-15/SBP-B01-C15-X001.sql) | worked example | CREATE TABLE scratch_stock |
| chapter-15 | [SBP-B01-C15-X002](chapter-15/SBP-B01-C15-X002.sql) | worked example | Chef Knife stock before the transfer |
| chapter-15 | [SBP-B01-C15-X003](chapter-15/SBP-B01-C15-X003.sql) | worked example | the transfer, committed |
| chapter-15 | [SBP-B01-C15-X004](chapter-15/SBP-B01-C15-X004.sql) | worked example | the second step breaks a rule |
| chapter-15 | [SBP-B01-C15-X005](chapter-15/SBP-B01-C15-X005.sql) | worked example | after ROLLBACK: nothing changed |
| chapter-15 | [SBP-B01-C15-X006](chapter-15/SBP-B01-C15-X006.sql) | worked example | a change, inspected, then rolled back |
| chapter-15 | [SBP-B01-C15-X007](chapter-15/SBP-B01-C15-X007.sql) | worked example | CREATE TABLE scratch_visits |
| chapter-15 | [SBP-B01-C15-X008](chapter-15/SBP-B01-C15-X008.sql) | worked example | the plan without an index |
| chapter-15 | [SBP-B01-C15-X009](chapter-15/SBP-B01-C15-X009.sql) | worked example | the plan with an index |
| chapter-15 | [SBP-B01-C15-D001-E1](chapter-15/SBP-B01-C15-D001-E1.sql) | SQL Detective evidence | The index nobody uses |
| chapter-15 | [SBP-B01-C15-D003-E1](chapter-15/SBP-B01-C15-D003-E1.sql) | SQL Detective evidence | March's refunds landed in February |
| chapter-15 | [SBP-B01-C15-E001](chapter-15/SBP-B01-C15-E001.sql) | exercise solution | Inside a transaction |
| chapter-15 | [SBP-B01-C15-E002](chapter-15/SBP-B01-C15-E002.sql) | exercise solution | Roll it back |
| chapter-15 | [SBP-B01-C15-E003](chapter-15/SBP-B01-C15-E003.sql) | exercise solution | Commit a restock |
| chapter-15 | [SBP-B01-C15-E004-S0](chapter-15/SBP-B01-C15-E004-S0.sql) | exercise solution | Start again after a failure |
| chapter-15 | [SBP-B01-C15-E004](chapter-15/SBP-B01-C15-E004.sql) | exercise solution | Start again after a failure |
| chapter-15 | [SBP-B01-C15-E005-S0](chapter-15/SBP-B01-C15-E005-S0.sql) | exercise solution | Before and after an index |
| chapter-15 | [SBP-B01-C15-E005](chapter-15/SBP-B01-C15-E005.sql) | exercise solution | Before and after an index |
| chapter-15 | [SBP-B01-C15-E006](chapter-15/SBP-B01-C15-E006.sql) | exercise solution | List the indexes |
| chapter-15 | [SBP-B01-C15-E007](chapter-15/SBP-B01-C15-E007.sql) | exercise solution | Cash and refunds by month |
| chapter-15 | [SBP-B01-C15-K001-S1](chapter-15/SBP-B01-C15-K001-S1.sql) | case solution | Refund reconciliation |
| chapter-15 | [SBP-B01-C15-K001-S2](chapter-15/SBP-B01-C15-K001-S2.sql) | case solution | Refund reconciliation |
| chapter-16 | [SBP-B01-C16-X001](chapter-16/SBP-B01-C16-X001.sql) | worked example | stage 1: one row per reporting month |
| chapter-16 | [SBP-B01-C16-X002](chapter-16/SBP-B01-C16-X002.sql) | worked example | stage 2: order metrics by month |
| chapter-16 | [SBP-B01-C16-X003](chapter-16/SBP-B01-C16-X003.sql) | worked example | stage 3a: collected cash by payment month |
| chapter-16 | [SBP-B01-C16-X004](chapter-16/SBP-B01-C16-X004.sql) | worked example | stage 3b: refunds by refund month |
| chapter-16 | [SBP-B01-C16-X005](chapter-16/SBP-B01-C16-X005.sql) | worked example | the Q1 management report |
| chapter-16 | [SBP-B01-C16-X006](chapter-16/SBP-B01-C16-X006.sql) | worked example | the old report's February row |
| chapter-16 | [SBP-B01-C16-X007](chapter-16/SBP-B01-C16-X007.sql) | worked example | check 1: totals from the source tables |
| chapter-16 | [SBP-B01-C16-D001-E1](chapter-16/SBP-B01-C16-D001-E1.sql) | SQL Detective evidence | March cash, doubled in places |
| chapter-16 | [SBP-B01-C16-D002-E1](chapter-16/SBP-B01-C16-D002-E1.sql) | SQL Detective evidence | February's missing evening |
| chapter-16 | [SBP-B01-C16-E001](chapter-16/SBP-B01-C16-E001.sql) | exercise solution | March's ordering customers |
| chapter-16 | [SBP-B01-C16-E002](chapter-16/SBP-B01-C16-E002.sql) | exercise solution | March order values |
| chapter-16 | [SBP-B01-C16-E003](chapter-16/SBP-B01-C16-E003.sql) | exercise solution | March cash in |
| chapter-16 | [SBP-B01-C16-E004](chapter-16/SBP-B01-C16-E004.sql) | exercise solution | March cash out |
| chapter-16 | [SBP-B01-C16-E005](chapter-16/SBP-B01-C16-E005.sql) | exercise solution | March net cash |
| chapter-16 | [SBP-B01-C16-E006](chapter-16/SBP-B01-C16-E006.sql) | exercise solution | The report, by category |
| chapter-16 | [SBP-B01-C16-D001-S1](chapter-16/SBP-B01-C16-D001-S1.sql) | SQL Detective | March cash, doubled in places |
| chapter-16 | [SBP-B01-C16-K001-S1](chapter-16/SBP-B01-C16-K001-S1.sql) | case solution | Monthly management report |
| chapter-16 | [SBP-B01-C16-K001-S2](chapter-16/SBP-B01-C16-K001-S2.sql) | case solution | Monthly management report |
