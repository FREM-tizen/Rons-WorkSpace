# The invoice that never arrived: an interface failure, start to finish

A flowchart of one of the most common problems in information systems: data that leaves one system and never fully arrives in the next. Here, a supplier invoice is read by an invoice-scanning tool, sent to SAP S/4HANA through an interface, and fails on the way in. Nothing crashes and nobody gets an error on screen. The invoice simply isn't there, until someone notices.

The scenario is a typical one, built for illustration. It isn't taken from a specific company.

## The flow

```mermaid
flowchart TD
    subgraph S1["1. The invoice arrives"]
        A["Supplier emails a PDF invoice"] --> B["Scanning tool reads the invoice (OCR)"]
        B --> C{"PO number and amounts read clearly?"}
        C -- No --> C1["AP clerk completes the fields by hand"]
        C1 --> D
        C -- Yes --> D["Interface sends the invoice to SAP as an IDoc (INVOIC)"]
    end

    subgraph S2["2. SAP checks the invoice"]
        D --> E{"PO found and supplier matches?"}
        E -- Yes --> F{"Goods receipt posted for the PO?"}
        F -- Yes --> G{"Price and quantity within tolerance?"}
        G -- Yes --> H["Invoice posted, IDoc status 53"]
        G -- No --> H2["Invoice posted but blocked for payment"]
    end

    subgraph S3["3. The problem"]
        E -- No --> X["IDoc fails with status 51: no invoice is created"]
        F -- No --> X
        X --> Y["The invoice is invisible in AP: no open item, no due date"]
    end

    subgraph S4["4. How the problem is found"]
        Y --> M1["Daily IDoc monitoring or an alert (BD87, WE02)"]
        Y --> M2["Month-end GR/IR and accruals review"]
        Y --> M3["Supplier asks about payment or sends a reminder"]
        M1 & M2 & M3 --> T["Ticket opened with the invoice number, IDoc number and error message"]
    end

    subgraph S5["5. The fix"]
        T --> R{"Root cause?"}
        R -- "Goods receipt missing" --> R1["Warehouse posts the goods receipt (MIGO)"]
        R -- "PO or master data error" --> R2["Purchasing corrects the PO or supplier data"]
        R1 & R2 --> P["Reprocess the IDoc (BD87)"]
        P --> H
    end

    subgraph S6["6. Payment"]
        H --> Q["Payment run pays on the due date (F110)"]
        H2 --> V["Buyer reviews the variance and releases the block (MRBR)"] --> Q
        Q --> K{"One-off case or a recurring problem?"}
        K -- "One-off" --> K1["Close the ticket"]
    end

    subgraph S7["7. Implementation: a permanent fix"]
        K -- "Recurring" --> CR["Change request: root cause analysis and how often it happens"]
        CR --> RQ["Business requirements: what the AP team and the warehouse need"]
        RQ --> FS["Functional design: alert on status 51, report of deliveries with no goods receipt, a clear error owner"]
        FS --> AP{"Approved by the process owner?"}
        AP -- No --> RQ
        AP -- Yes --> DV["Configuration and development in the DEV system"]
        DV --> TS["Testing in QA: unit test, integration test, user acceptance test"]
        TS --> TP{"Tests passed?"}
        TP -- No --> DV
        TP -- Yes --> GL["Transport to production, go-live and hypercare"]
        GL --> KP["Track the result: fewer failed IDocs, faster detection"]
    end
```

## Step by step

### 1. The invoice arrives

The supplier sends a PDF. A scanning tool reads the supplier, PO number, quantities and amounts. Where it can't read a field with confidence, an accounts payable clerk fills it in. The tool then sends the invoice to SAP as an IDoc, SAP's standard format for exchanging documents between systems.

### 2. SAP checks the invoice

SAP runs the same checks a clerk would run in MIRO: does the PO exist, does the supplier match, has the goods receipt been posted, and are price and quantity within tolerance. When everything matches, the invoice is posted and the IDoc gets status 53 (posted).

### 3. The problem

In this case the warehouse received the goods but hadn't posted the goods receipt yet. The PO is set for GR-based invoice verification, so SAP can't match the invoice and the IDoc stops with status 51 (application document not posted).

This is what makes interface errors dangerous. When a clerk enters an invoice by hand, SAP shows the error on screen and the clerk deals with it right away. Through an interface, the error sits in a log. Accounts payable has no open item, no due date and no reason to think anything is wrong.

### 4. How the problem is found

| Detection path | When it catches the problem | Cost of catching it here |
| --- | --- | --- |
| Daily IDoc monitoring or an automatic alert | The same day or the next | Almost none |
| Month-end GR/IR and accruals review | Up to a few weeks later | Wrong accruals, lost early-payment discount |
| Supplier reminder | After the due date | Late payment, damage to the supplier relationship, possible delivery hold |

All three paths end the same way: a ticket with the invoice number, the IDoc number and the error message, so whoever fixes it can find the document quickly.

### 5. The fix

The error message points to the cause. If the goods receipt is missing, the warehouse posts it. If the PO or supplier data is wrong, purchasing corrects it. The IDoc is then reprocessed in BD87, and SAP runs the same checks again. This time they pass, and the invoice is posted.

### 6. Payment

The invoice now has a due date and the payment run picks it up. If it was posted but blocked for a price or quantity difference, the buyer reviews it and releases the block first. Then comes the question that decides what happens next: was this a one-off, or does it keep happening?

### 7. Implementation: a permanent fix

If failed invoices keep showing up, fixing them one at a time isn't enough. The problem becomes a project, and it goes through the same stages as any change to an ERP system:

1. **Change request:** the root cause, how often it happens and what it costs, so the business can decide whether the fix is worth it.
2. **Business requirements:** what each side needs. Accounts payable needs to know about a failed invoice on day one. The warehouse needs to know which deliveries still have no goods receipt.
3. **Functional design:** the solution in SAP terms. Here that's an automatic alert to the AP team for every inbound invoice IDoc in status 51, a weekly report of POs with goods delivered but no goods receipt posted, and a named owner for interface errors. The process owner approves the design before anything is built.
4. **Configuration and development:** the consultant configures the alert and the developer builds the report, in the development system (DEV).
5. **Testing:** a unit test of each piece, an integration test of the whole flow from scanning tool to payment, and a user acceptance test in which AP and warehouse users try it with real scenarios in the quality system (QA). Anything that fails goes back to development.
6. **Go-live:** the change is moved to production through a transport, users are shown what's new, and the team watches closely in the first weeks (hypercare).
7. **Measuring the result:** fewer failed IDocs, and failed ones found the same day instead of by the supplier.

## Where AI helps with problems like this

The same pattern, data that fails quietly between systems, shows up far beyond SAP. A few places where AI tools already help, with a person still checking the result:

- **Reading error logs:** an AI assistant can group thousands of interface or application errors by cause and explain each group in plain language, so the team starts with the biggest group instead of scrolling through logs.
- **Spotting unusual patterns:** anomaly detection on volumes and timings, such as a sudden drop in invoices from one supplier or a nightly job that suddenly takes twice as long, can raise an alert before users notice anything.
- **Sorting support tickets:** AI can tag incoming tickets by system and type, suggest who should own each one, and point to similar tickets that were already solved.
- **Suggesting a root cause:** given the error message, the document and the process steps, an assistant can list the likely causes and the checks to run, which shortens the first hour of an investigation.
- **Checking data quality:** it can flag duplicate suppliers or customers, missing fields and values that don't fit, in an ERP, a CRM or a plain spreadsheet, before bad data causes errors downstream.
- **Writing and testing changes:** it can turn a requirement into a first draft of a functional spec, generate test cases including edge cases, and help write scripts or queries, which a consultant or developer then reviews.
- **Documentation and training:** it can turn a fix into a clear how-to for users, so the next person who hits the same problem knows what to do.

AI speeds up finding and explaining problems. The decisions, such as what to change, what to approve and what to move to production, stay with the people who own the process.

## Summary

The most expensive problems in information systems are often the quiet ones. Here nothing broke: one step in the process, posting the goods receipt, happened late, and the interface stopped the invoice exactly as it was designed to. The real problem was that nobody was watching the interface, so the error was found by the supplier instead of by the system.

There are two levels of fixing it. The immediate fix posts the missing goods receipt and reprocesses the invoice, so the supplier gets paid. The permanent fix goes through requirements, design, development, testing and go-live, so the next failure is caught on day one. The lesson for any ERP rollout is to design how errors are found together with how data flows: every interface needs an owner, a monitor and an alert.
