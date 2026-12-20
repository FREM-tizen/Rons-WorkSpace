# Data migration validation: SAP ECC to S/4HANA

Every S/4HANA migration has the same nervous moment: the vendor master data and open items have been loaded, and someone has to sign off that what arrived in the new system matches what left the old one. This folder is a small, working version of the checks a functional consultant runs before that sign-off, written in Python and SQL.

All the data is made up. The suppliers, tax IDs and amounts are invented for this example.

## The scenario

A company is moving its supplier data from SAP ECC to SAP S/4HANA. In S/4HANA, vendors become Business Partners with the supplier role, so every legacy vendor number (LIFNR) maps to a new Business Partner number. The migration moves two objects:

- **Vendor master data:** name, country, tax ID, payment terms and reconciliation account.
- **Open items:** unpaid supplier invoices, which must arrive with the same amounts so the payables balance is the same on both sides.

## What's in the folder

| File | What it is |
| --- | --- |
| [data/source_ecc_vendors.csv](data/source_ecc_vendors.csv) | Legacy extract of vendors, with ECC field names (LIFNR, NAME1, STCD1, ZTERM, AKONT) |
| [data/target_s4_business_partners.csv](data/target_s4_business_partners.csv) | What was loaded into S/4HANA, with the legacy ID kept for tracing |
| [data/source_ecc_open_items.csv](data/source_ecc_open_items.csv) | Legacy open supplier items |
| [data/target_s4_open_items.csv](data/target_s4_open_items.csv) | Open items as loaded into S/4HANA |
| [data/valid_payment_terms.csv](data/valid_payment_terms.csv) | The payment terms configured in the target system |
| [checks.sql](checks.sql) | The eight validation checks, one SQL query each |
| [validate.py](validate.py) | Loads the files into an in-memory database, runs the checks and writes the report |
| [report.md](report.md) | The report from the last run |

## The checks

| # | Check | Why it matters |
| --- | --- | --- |
| 1 | Duplicate vendors in the source, by tax ID | Duplicates get paid twice and split the supplier's history |
| 2 | Mandatory fields missing in the source | The load fails or creates suppliers that can't be paid |
| 3 | Vendors not migrated | Their invoices have nowhere to go in the new system |
| 4 | Field values changed during migration | A mapping rule or a default changed data nobody meant to change |
| 5 | Target values not in the allowed list | A value that isn't configured breaks posting and the payment run |
| 6 | Open items missing in the target | An unpaid invoice disappears from payables |
| 7 | Open items with a different amount | The supplier balance no longer agrees with the old system |
| 8 | Totals per company code | The figure finance signs off on: counts and totals must match |

## What the sample run found

The sample data has the kind of problems a real mock load turns up. The script found all of them:

- **A duplicate supplier:** Galil Steel exists twice with the same tax ID, and both copies were migrated.
- **Missing data:** one supplier has no tax ID, one has no payment terms and one has no reconciliation account. The last one was rejected by the load, so it never arrived.
- **A silent default:** the supplier with no payment terms arrived with Z000, due immediately, because of a default in the mapping. Nobody chose that.
- **A typo in the mapping:** one foreign supplier arrived with payment terms Z90, which doesn't exist in the target system.
- **Open items:** the rejected supplier's invoice of 2,360.00 ILS is missing, and one invoice arrived as 9,404.00 instead of 9,440.00.
- **Totals:** together, payables in S/4HANA are 2,396.00 ILS lower than in ECC, which is exactly the missing invoice plus the 36.00 difference.

Each finding goes back to its owner before the next mock load: purchasing merges the duplicate and completes the missing fields in the legacy system, and the migration team fixes the two mapping rules.

## How to run it

```bash
python3 validate.py
```

It needs only Python 3.9 or later, with no extra packages. To try it on other data, replace the files in `data/` with extracts that use the same columns.

## How this fits a real project

On a real project, the same checks run after every mock load and again at cutover, against extracts from the migration tool (such as the SAP S/4HANA Migration Cockpit) and reports from both systems. The logic is the same for any ERP move, whether the target is SAP, Oracle or Microsoft Dynamics 365: make sure the data is complete, valid and in balance before anyone posts in the new system.

Built with Claude, which wrote the script and the sample data for the checks and the scenario.
