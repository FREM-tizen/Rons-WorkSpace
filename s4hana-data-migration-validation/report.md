# Migration validation report

8 of 8 checks found issues.

Files loaded:

- source_ecc_vendors.csv: 12 rows
- target_s4_business_partners.csv: 11 rows
- source_ecc_open_items.csv: 12 rows
- target_s4_open_items.csv: 11 rows
- valid_payment_terms.csv: 5 rows

## 1. Duplicate vendors in the source (same tax ID): FAIL (1)

| tax_id | legacy_vendors | names |
|---|---|---|
| 510000017 | 100001, 100009 | Galil Steel Ltd / Galil Steel Ltd. |

## 2. Mandatory fields missing in the source: FAIL (3)

| legacy_vendor | name | missing |
|---|---|---|
| 100006 | Eilat Marine Services | tax ID |
| 100007 | Arava Chemicals Ltd | payment terms |
| 100010 | Jezreel Cleaning Services | reconciliation account |

## 3. Vendors not migrated: FAIL (1)

| legacy_vendor | name |
|---|---|
| 100010 | Jezreel Cleaning Services |

## 4. Field values changed during migration: FAIL (2)

| legacy_vendor | business_partner | field | source_value | target_value |
|---|---|---|---|---|
| 100007 | 2000007 | payment terms |  | Z000 |
| 100012 | 2000012 | payment terms | Z060 | Z90 |

## 5. Target values not in the allowed list (payment terms): FAIL (1)

| business_partner | name | payment_terms |
|---|---|---|
| 2000012 | Bavaria Tools GmbH | Z90 |

## 6. Open items missing in the target: FAIL (1)

| legacy_document | legacy_vendor | amount_ils |
|---|---|---|
| 5100000110 | 100010 | 2360.00 |

## 7. Open items with a different amount: FAIL (1)

| legacy_document | legacy_vendor | source_ils | target_ils | difference |
|---|---|---|---|---|
| 5100000106 | 100004 | 9440.00 | 9404.00 | -36.00 |

## 8. Totals per company code (reconciliation sign-off): FAIL (1)

| company_code | source_items | target_items | source_total_ils | target_total_ils | difference |
|---|---|---|---|---|---|
| 1000 | 12 | 11 | 113180.50 | 110784.50 | -2396.00 |
