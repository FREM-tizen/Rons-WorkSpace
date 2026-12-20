"""Validate a vendor data migration from SAP ECC to SAP S/4HANA.

Loads the legacy extract and the target load files into an in-memory
SQLite database, runs every check in checks.sql, prints the results and
writes them to report.md. Uses only the Python standard library.

Run:  python3 validate.py
"""
import csv
import sqlite3
from pathlib import Path

HERE = Path(__file__).resolve().parent
DATA = HERE / "data"

TABLES = {
    "src_vendors": ("source_ecc_vendors.csv", {}),
    "tgt_partners": ("target_s4_business_partners.csv", {}),
    "src_items": ("source_ecc_open_items.csv", {"DMBTR": "REAL"}),
    "tgt_items": ("target_s4_open_items.csv", {"AMOUNT": "REAL"}),
    "valid_terms": ("valid_payment_terms.csv", {}),
}


def load(db: sqlite3.Connection) -> dict:
    counts = {}
    for table, (filename, types) in TABLES.items():
        with open(DATA / filename, newline="", encoding="utf-8") as f:
            rows = list(csv.DictReader(f))
        cols = list(rows[0].keys())
        col_defs = ", ".join(f'"{c}" {types.get(c, "TEXT")}' for c in cols)
        db.execute(f'CREATE TABLE {table} ({col_defs})')
        marks = ", ".join("?" for _ in cols)
        db.executemany(
            f"INSERT INTO {table} VALUES ({marks})",
            [[r[c].strip() for c in cols] for r in rows],
        )
        counts[filename] = len(rows)
    return counts


def read_checks() -> list:
    checks, name, lines = [], None, []
    for line in (HERE / "checks.sql").read_text(encoding="utf-8").splitlines():
        if line.startswith("-- name:"):
            if name:
                checks.append((name, "\n".join(lines)))
            name, lines = line.removeprefix("-- name:").strip(), []
        elif name and not line.startswith("--"):
            lines.append(line)
    if name:
        checks.append((name, "\n".join(lines)))
    return checks


def md_table(headers, rows) -> str:
    out = ["| " + " | ".join(headers) + " |", "|" + "---|" * len(headers)]
    out += ["| " + " | ".join(str(v) for v in r) + " |" for r in rows]
    return "\n".join(out)


def main() -> None:
    db = sqlite3.connect(":memory:")
    counts = load(db)
    report = ["# Migration validation report", "", "Files loaded:", ""]
    report += [f"- {name}: {n} rows" for name, n in counts.items()]
    failed = 0
    for name, sql in read_checks():
        cur = db.execute(sql)
        rows = cur.fetchall()
        headers = [d[0] for d in cur.description]
        status = "PASS" if not rows else f"FAIL ({len(rows)})"
        failed += bool(rows)
        print(f"{status:<10} {name}")
        report += ["", f"## {name}: {status}", ""]
        report.append(md_table(headers, rows) if rows else "No issues found.")
    summary = f"{failed} of {len(read_checks())} checks found issues."
    print("\n" + summary)
    report[1:1] = ["", summary]
    (HERE / "report.md").write_text("\n".join(report) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
