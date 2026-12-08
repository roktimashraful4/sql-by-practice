"""Re-run every Book 01 query against a fresh copy of Northstar and compare with the book.

Requires: PostgreSQL 16+, Python 3.10+, and `pip install "psycopg[binary]"`.
Usage: python3 tools/check_book01.py "host=localhost user=postgres password=..."
It creates and drops temporary databases named sbp_check_*.
"""
import json
import os
import sys
import uuid

import psycopg
from psycopg.adapt import Loader

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OIDS = [16, 18, 19, 20, 21, 23, 25, 26, 114, 700, 701, 1042, 1043, 1082, 1083, 1114, 1184, 1186, 1266, 1700, 2950, 3802]


class AsText(Loader):
    def load(self, data):
        return bytes(data).decode()


def main():
    dsn = sys.argv[1] if len(sys.argv) > 1 else "host=localhost user=postgres"
    base = os.path.join(ROOT, "datasets", "northstar", "v1")
    setup = [open(os.path.join(base, f)).read() for f in ("schema.sql", "seed-mini.sql", "labs.sql")]
    cases = json.load(open(os.path.join(ROOT, "book-01-sql-by-practice", "expected-results.json")))
    admin = psycopg.connect(dsn + " dbname=postgres", autocommit=True)
    tpl = "sbp_check_tpl"
    admin.execute(f"DROP DATABASE IF EXISTS {tpl}")
    admin.execute(f"CREATE DATABASE {tpl} TEMPLATE template0 ENCODING 'UTF8' LC_COLLATE 'C' LC_CTYPE 'C'")
    with psycopg.connect(dsn + f" dbname={tpl}", autocommit=True) as c:
        for s in setup:
            c.execute(s)
    passed = failed = 0
    for cid, case in sorted(cases.items()):
        db = "sbp_check_" + uuid.uuid4().hex[:10]
        admin.execute(f"CREATE DATABASE {db} TEMPLATE {tpl}")
        try:
            with psycopg.connect(dsn + f" dbname={db}", autocommit=True) as c:
                for oid in OIDS:
                    c.adapters.register_loader(oid, AsText)
                c.execute("SET TimeZone = 'UTC'; SET DateStyle = 'ISO, MDY';")
                for p in case["pre"]:
                    c.execute(p)
                got = None
                try:
                    cur = c.cursor()
                    cur.execute(case["sql"])
                    got = {"columns": [], "rows": []}
                    while True:
                        if cur.description is not None:
                            got = {"columns": [d.name for d in cur.description], "rows": [list(r) for r in cur.fetchall()]}
                        if not cur.nextset():
                            break
                except psycopg.Error as e:
                    got = {"error": {"sqlstate": e.sqlstate, "message": e.diag.message_primary}}
            want = {k: v for k, v in case.items() if k in ("columns", "rows", "error")}
            if "rows" in want and "rows" in got and sorted(map(str, want["rows"])) == sorted(map(str, got["rows"])) \
                    and want["columns"] == got["columns"]:
                ok = True
            else:
                ok = want == got
            passed += ok
            failed += not ok
            if not ok:
                print("DIFF", cid)
        finally:
            admin.execute(f"DROP DATABASE {db} WITH (FORCE)")
    admin.execute(f"DROP DATABASE {tpl}")
    print(f"{passed} passed, {failed} differ")


if __name__ == "__main__":
    main()
