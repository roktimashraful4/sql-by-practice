<div align="center">

<h1>SQL by Practice</h1>

<p><em>Learn SQL the way it is used at work: one tested problem at a time.</em></p>
<p>A PostgreSQL book series by <b>Roktim Ashraful</b></p>

<br>

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="https://www.amazon.com/dp/B0HV7GX8HT"><img src="assets/covers/book-01-sql-by-practice.png" width="260" alt="SQL by Practice, Volume 01, paperback by Roktim Ashraful"></a>
      <br><br>
      <sub>VOLUME 01</sub><br>
      <b>SQL by Practice</b><br>
      <sub>150 exercises · 50 SQL Detective tasks · 10 business cases</sub>
      <br><br>
      <a href="https://www.amazon.com/dp/B0HV7GX8HT"><img src="https://img.shields.io/badge/Buy%20on%20Amazon-Paperback-C4B5FD?style=for-the-badge&labelColor=111115" alt="Buy SQL by Practice on Amazon"></a>
      <br>
      <b><a href="https://www.amazon.com/dp/B0HV7GX8HT">Buy on Amazon →</a></b>
      <br>
      <sub><a href="book-01-sql-by-practice/">Companion files</a></sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="https://www.amazon.com/dp/B0HV77RKNH"><img src="assets/covers/book-02-sql-problem-solving-workbook.png" width="260" alt="SQL Problem Solving Workbook, Volume 02, paperback by Roktim Ashraful"></a>
      <br><br>
      <sub>VOLUME 02</sub><br>
      <b>SQL Problem Solving Workbook</b><br>
      <sub>300 problems · 30 detective cases · hints and full solutions</sub>
      <br><br>
      <a href="https://www.amazon.com/dp/B0HV77RKNH"><img src="https://img.shields.io/badge/Buy%20on%20Amazon-Paperback-FCD34D?style=for-the-badge&labelColor=111115" alt="Buy SQL Problem Solving Workbook on Amazon"></a>
      <br>
      <b><a href="https://www.amazon.com/dp/B0HV77RKNH">Buy on Amazon →</a></b>
      <br>
      <sub><a href="book-02-sql-problem-solving-workbook/">Companion files</a></sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="book-03-sql-interview-mastery/"><img src="assets/covers/book-03-sql-interview-mastery-coming-soon.png" width="260" alt="SQL Interview Mastery, Volume 03, coming soon"></a>
      <br><br>
      <sub>VOLUME 03</sub><br>
      <b>SQL Interview Mastery</b><br>
      <sub>250 interview questions · 10 mock interviews · a 30-day plan</sub>
      <br><br>
      <img src="https://img.shields.io/badge/Coming-Soon-5EEAD4?style=for-the-badge&labelColor=111115" alt="Coming soon">
      <br>
      <sub><a href="book-03-sql-interview-mastery/">Companion files</a></sub>
    </td>
  </tr>
</table>

<sub>Every query in every book was run on PostgreSQL, and every result is real. This repository holds the datasets, the runnable queries and the expected results.</sub>

</div>

---

## About this repository

Companion code and data for the *SQL by Practice* book series by Roktim Ashraful.
Every book in the series stands on its own; this repository adds convenience:
the practice datasets as files, every printed query as a runnable script, and
the expected result of each one. Nothing here is required to use the books.

| Vol. | Book | What it covers | Status |
|---|---|---|---|
| 01 | [SQL by Practice](book-01-sql-by-practice/) | Foundation: first SQL skills, 150 exercises, 50 detective tasks, 10 cases. | published · [Amazon](https://www.amazon.com/dp/B0HV7GX8HT) |
| 02 | [SQL Problem Solving Workbook](book-02-sql-problem-solving-workbook/) | 300 practice problems with worked solutions. | published · [Amazon](https://www.amazon.com/dp/B0HV77RKNH) |
| 03 | [SQL Interview Mastery](book-03-sql-interview-mastery/) | 250 interview questions and 10 mock interviews. | coming soon |
| 04 | [SQL for Data Analysts](book-04-sql-for-data-analysts/) | 80 analytical exercises and 8 portfolio projects. | planned |
| 05 | [SQL for Backend Developers](book-05-sql-for-backend-developers/) | 8 implementation labs and 12 production incidents. | planned |
| 06 | [SQL Through Business Case Studies](book-06-sql-through-business-case-studies/) | 25 business cases across six departments. | planned |
| 07 | [SQL Performance Engineering](book-07-sql-performance-engineering/) | 15 benchmark labs and 30 tuning exercises. | planned |
| 08 | [SQL for Data Engineers](book-08-sql-for-data-engineers/) | 40 transformation labs and 6 pipeline projects. | planned |
| 09 | [SQL for AI Engineers](book-09-sql-for-ai-engineers/) | 60 evaluation cases and 6 secure agent labs. | planned |

## Quick start

```text
psql -c "CREATE DATABASE northstar TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';"
cd datasets/northstar/v1
psql -d northstar -f load.sql
psql -d northstar -c "ALTER DATABASE northstar SET timezone TO 'UTC';"
```

Then open `book-01-sql-by-practice/` and run any file with `psql -d northstar -f <file>`.

For Book 02, create a database with the C collation and load all three datasets:

```text
psql -c "CREATE DATABASE workbook TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';"
cd book-02-sql-problem-solving-workbook
psql -d workbook -f setup.sql
```

For Book 03, create a database with the C collation and load the practice data:

```text
psql -c "CREATE DATABASE interview TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C';"
cd book-03-sql-interview-mastery
psql -d interview -f setup.sql
```

## Found a mistake?

Open an issue and include the stable ID printed next to the exercise (for example
`SBP-B01-C10-D002`), the book edition, and what you expected. Corrections are listed in
[ERRATA.md](ERRATA.md).

## License

- Code (`*.sql` files outside `datasets/`, and `tools/`): MIT License, see [LICENSE](LICENSE).
- Datasets (`datasets/`): CC0 1.0, dedicated to the public domain, see [datasets/LICENSE](datasets/LICENSE).
- The books' text and figures are not part of this repository and remain © Roktim Ashraful.
