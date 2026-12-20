# Procure-to-pay in SAP S/4HANA: MM and FI end to end

A walkthrough of the procure-to-pay (P2P) process in SAP S/4HANA, following one purchase from the requirement to the payment and showing what each step posts in Financial Accounting. It covers the two modules I work in: MM for the logistics side and FI/CO for the accounting side.

The example is made up for illustration. The company, supplier and figures are not real.

## The scenario

- **Company:** a manufacturing company in Israel, company code currency ILS.
- **Material:** steel bolts M10, a stock material with **standard price control (S)** at **50 ILS per unit**.
- **Need:** 100 units for the production warehouse.
- **Supplier:** an Israeli supplier, set up as a Business Partner with the supplier role.
- **VAT:** 18% input VAT, the Israeli rate since January 2025.
- **Twist:** the supplier invoices at 51 ILS per unit, 2% above the PO price, which is within the invoice tolerance. This shows how a price variance is posted.

## Process flow

```mermaid
flowchart LR
    A[Purchase requisition<br/>ME51N] --> B[Release<br/>ME54N]
    B --> C[Purchase order<br/>ME21N]
    C --> D[Goods receipt<br/>MIGO 101]
    D --> E[Supplier invoice<br/>MIRO]
    E --> F[Payment run<br/>F110]
    D -.-> G[Goods issue to cost center<br/>MIGO 201]
```

| Step | What happens | Transaction | Fiori app | Posts in FI? |
| --- | --- | --- | --- | --- |
| 1 | The warehouse asks for 100 units | ME51N | Manage Purchase Requisitions | No |
| 2 | Purchasing creates a PO at 50 ILS per unit | ME21N | Manage Purchase Orders | No (commitment only) |
| 3 | The warehouse receives the goods | MIGO, movement type 101 | Post Goods Movement | Yes |
| 4 | Accounts payable posts the invoice | MIRO | Create Supplier Invoice | Yes |
| 5 | The payment run pays the supplier | F110 | Manage Automatic Payments | Yes |
| 6 | Production takes 20 units for a cost center | MIGO, movement type 201 | Post Goods Movement | Yes (FI and CO) |

## What each step posts

### Step 3: goods receipt

Inventory is valued at the standard price, and the GR/IR clearing account records that goods arrived but have not been invoiced yet.

| Account | Account key | Debit | Credit |
| --- | --- | ---: | ---: |
| Raw materials inventory | BSX | 5,000 | |
| GR/IR clearing | WRX | | 5,000 |

### Step 4: supplier invoice and three-way match

MIRO compares the invoice with the PO and the goods receipt (the three-way match). The invoice is 5,100 ILS net, 100 ILS above the received value. Because the material uses standard price control, the difference goes to a price difference account, not to inventory.

| Account | Account key | Debit | Credit |
| --- | --- | ---: | ---: |
| GR/IR clearing | WRX | 5,000 | |
| Price differences | PRD | 100 | |
| Input VAT 18% | VST (tax code) | 918 | |
| Supplier payable (reconciliation account) | | | 6,018 |

With **moving average price control (V)**, the same 100 ILS would go to inventory instead, as long as the stock is still on hand.

### Step 5: payment

The automatic payment run picks up the open item when it is due and clears it.

| Account | Debit | Credit |
| --- | ---: | ---: |
| Supplier payable | 6,018 | |
| Bank outgoing clearing | | 6,018 |

Once the bank statement is imported, the bank clearing account is cleared against the main bank account.

### Step 6: consumption and the CO side

When production takes 20 units to a cost center, inventory goes down and the cost lands on the cost center in Controlling.

| Account | Account key | Debit | Credit | CO object |
| --- | --- | ---: | ---: | --- |
| Raw material consumption | GBB-VBR | 1,000 | | Production cost center |
| Raw materials inventory | BSX | | 1,000 | |

For non-stock items, such as office supplies bought on a PO with account assignment K (cost center), the goods receipt posts straight to the expense account and the cost center, with no inventory step.

All of these entries are in [journal-entries.csv](journal-entries.csv), and each document balances.

## Where the accounts come from

The account keys above (BSX, WRX, PRD, GBB) are resolved by **automatic account determination** in transaction OBYC, using the valuation class on the material master. The tax code on the invoice picks the input VAT account. Getting this mapping right is a core part of an FI/MM rollout, because every goods movement and invoice relies on it.

## What's different in S/4HANA

- **Business Partner:** suppliers are maintained in transaction BP with supplier and FI supplier roles, replacing the old vendor master transactions.
- **Universal Journal:** FI and CO postings go to one table, ACDOCA, so the cost center line in step 6 is part of the same document, with no separate reconciliation between FI and CO.
- **Material Ledger:** inventory valuation always runs through the Material Ledger in S/4HANA.
- **Fiori apps:** most steps have a Fiori app alongside the classic transaction.

## Controls I'd check on a rollout

- **Segregation of duties:** the person who creates POs should not post invoices or run payments.
- **Release strategy:** requisitions and POs above a set amount need approval.
- **Invoice tolerances:** limits on price and quantity differences, with invoices above them blocked for payment until someone reviews them.
- **GR/IR clearing:** regular review of open GR/IR items at month end, with MR11 to clear old differences.
- **Payment proposal review:** someone checks the F110 proposal before the payment run is executed.

## Useful reports

| Report | Transaction |
| --- | --- |
| Purchase orders by material or supplier | ME2M, ME2L |
| Stock overview | MMBE, MB52 |
| Supplier open and cleared items | FBL1N |
| Purchase order history (GR and invoice per item) | ME23N, PO history tab |

## Notes

- Israeli suppliers often have withholding tax settings in their master data. That is left out here to keep the example focused.
- Account names, tolerances and release levels vary by company. The values here show the logic, not a specific configuration.
