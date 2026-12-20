-- Migration validation checks: legacy ECC vendors and open items vs. S/4HANA Business Partners.
-- Each check is one query. A query that returns no rows means the check passed.
-- The runner (validate.py) splits this file on the "-- name:" lines.

-- name: 1. Duplicate vendors in the source (same tax ID)
SELECT STCD1 AS tax_id,
       GROUP_CONCAT(LIFNR, ', ') AS legacy_vendors,
       GROUP_CONCAT(NAME1, ' / ') AS names
FROM src_vendors
WHERE STCD1 <> ''
GROUP BY STCD1
HAVING COUNT(*) > 1;

-- name: 2. Mandatory fields missing in the source
SELECT LIFNR AS legacy_vendor, NAME1 AS name,
       TRIM(CASE WHEN STCD1 = '' THEN 'tax ID ' ELSE '' END ||
            CASE WHEN ZTERM = '' THEN 'payment terms ' ELSE '' END ||
            CASE WHEN AKONT = '' THEN 'reconciliation account' ELSE '' END) AS missing
FROM src_vendors
WHERE STCD1 = '' OR ZTERM = '' OR AKONT = '';

-- name: 3. Vendors not migrated
SELECT s.LIFNR AS legacy_vendor, s.NAME1 AS name
FROM src_vendors s
LEFT JOIN tgt_partners t ON t.LEGACY_ID = s.LIFNR
WHERE t.PARTNER IS NULL;

-- name: 4. Field values changed during migration
SELECT s.LIFNR AS legacy_vendor, t.PARTNER AS business_partner,
       'payment terms' AS field, s.ZTERM AS source_value, t.PAYMENT_TERMS AS target_value
FROM src_vendors s JOIN tgt_partners t ON t.LEGACY_ID = s.LIFNR
WHERE s.ZTERM <> t.PAYMENT_TERMS
UNION ALL
SELECT s.LIFNR, t.PARTNER, 'tax ID', s.STCD1, t.TAX_ID
FROM src_vendors s JOIN tgt_partners t ON t.LEGACY_ID = s.LIFNR
WHERE s.STCD1 <> t.TAX_ID
UNION ALL
SELECT s.LIFNR, t.PARTNER, 'reconciliation account', s.AKONT, t.RECON_ACCOUNT
FROM src_vendors s JOIN tgt_partners t ON t.LEGACY_ID = s.LIFNR
WHERE s.AKONT <> t.RECON_ACCOUNT;

-- name: 5. Target values not in the allowed list (payment terms)
SELECT t.PARTNER AS business_partner, t.NAME AS name, t.PAYMENT_TERMS AS payment_terms
FROM tgt_partners t
LEFT JOIN valid_terms v ON v.ZTERM = t.PAYMENT_TERMS
WHERE v.ZTERM IS NULL;

-- name: 6. Open items missing in the target
SELECT s.BELNR AS legacy_document, s.LIFNR AS legacy_vendor, printf('%.2f', s.DMBTR) AS amount_ils
FROM src_items s
LEFT JOIN tgt_items t ON t.LEGACY_DOC = s.BELNR
WHERE t.LEGACY_DOC IS NULL;

-- name: 7. Open items with a different amount
SELECT s.BELNR AS legacy_document, s.LIFNR AS legacy_vendor,
       printf('%.2f', s.DMBTR) AS source_ils, printf('%.2f', t.AMOUNT) AS target_ils,
       printf('%.2f', t.AMOUNT - s.DMBTR) AS difference
FROM src_items s
JOIN tgt_items t ON t.LEGACY_DOC = s.BELNR
WHERE ROUND(t.AMOUNT - s.DMBTR, 2) <> 0;

-- name: 8. Totals per company code (reconciliation sign-off)
SELECT s.BUKRS AS company_code,
       s.n AS source_items, t.n AS target_items,
       printf('%.2f', s.total) AS source_total_ils, printf('%.2f', t.total) AS target_total_ils,
       printf('%.2f', t.total - s.total) AS difference
FROM (SELECT BUKRS, COUNT(*) n, SUM(DMBTR) total FROM src_items GROUP BY BUKRS) s
JOIN (SELECT BUKRS, COUNT(*) n, SUM(AMOUNT) total FROM tgt_items GROUP BY BUKRS) t USING (BUKRS)
WHERE s.n <> t.n OR ROUND(t.total - s.total, 2) <> 0;
