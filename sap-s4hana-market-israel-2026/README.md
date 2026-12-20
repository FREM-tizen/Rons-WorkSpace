# SAP S/4HANA in Israel: a 2026 market snapshot

A short research brief I put together in December 2026, working with Claude, to answer one question: where does SAP functional work stand in the Israeli job market right now, and why?

## Why I did it

I came out of two SAP rollouts and a year of financial analysis, and I wanted to choose my next step from evidence rather than from job titles. So I used Claude to gather recent public sources, compare them, and turn them into a clear recommendation. This folder is the public part of that work.

## Key findings

1. **Tech hiring is steady but tilted.** The Israel Innovation Authority's Human Capital survey (August 2026) found software companies cutting while hardware, defense and deep tech grow. Planned hiring for the second half of 2026 fell from 7.2% to 5.9%.
2. **Junior roles are harder to get.** Aman Group (June 2026) and Bar-Ilan University (January 2026) both describe falling demand for juniors, with hiring cycles of 45 to 60 days.
3. **AI pressure lands first on generic roles.** The Israeli Employment Service (November 2026) reports that job seekers from AI-exposed jobs, such as software development, customer service and admin, are up 52% since 2022. Functional ERP work is built around business processes and people, so it is less exposed.
4. **SAP has a deadline behind it.** SAP's mainstream maintenance for ECC ends at the end of 2027 (extended maintenance runs to 2030 at extra cost), which pushes companies to move to S/4HANA. In Israel, Bituach Leumi published an S/4HANA tender in October 2026 that asks vendors to field a large team with S/4HANA experience. Integrators that win projects like this need functional people.

## What it means for an SAP functional role

- **FI/CO** is the strongest fit for someone with finance experience: it is where the business side of reporting, collections and profitability meets the system.
- **MM** is a natural second module for an industrial engineer, since it covers purchasing, inventory and the procure-to-pay flow.
- **Process mapping skills** (BPMN, UML, flow charts) carry straight over into requirements and design work on a rollout.
- **The common gap** is the experience bar. Many listings ask for three years or more, so integrators and implementation specialist roles are the realistic entry point, along with an SAP Certified Associate exam in S/4HANA Financial Accounting or Sourcing and Procurement.

## SAP compared with other information systems

SAP isn't the only system an Israeli company can run its business on. Where each one fits says a lot about where SAP work comes from.

### ERP systems seen in Israel

| System | Typical customers | Strengths | Weak points |
| --- | --- | --- | --- |
| **SAP S/4HANA** | Large companies, multinationals and public bodies | Deep, integrated finance and logistics; strong controls and audit trail; global standard that consultants and auditors know | Expensive and long to implement; needs specialist consultants; portfolio is complex |
| **Priority** (Israeli) | Small and midsize companies, especially manufacturers and distributors | Built for Israeli requirements; competitively priced; fast to deploy | Less depth for very large or global groups; smaller pool of experts abroad |
| **Oracle Fusion Cloud ERP** | Large and midsize enterprises, cloud first | Broad cloud suite with one data model; strong finance | Pricing complexity; complex to implement |
| **Oracle NetSuite** | Growing companies and subsidiaries, including tech startups | Quick cloud setup; good for multi-entity reporting | Less suited to complex manufacturing or very large groups |
| **Microsoft Dynamics 365** | Midsize companies already on Microsoft tools | Works with Excel, Power BI and Azure; Copilot built in | Customization can get complex; manufacturing often relies on add-ons |
| **SAP Business One** | Small companies that want a path to grow internationally | Localized version for Israel; SAP brand at small-business scale | A separate product from S/4HANA, with different skills |

### What the analysts say

- In Gartner's 2025 Magic Quadrant for Cloud ERP for Product-Centric Enterprises, the Leaders were Oracle (Fusion and NetSuite), Microsoft, SAP, IFS, Epicor and Infor. Priority was named a Niche Player for the fifth year in a row.
- Priority, headquartered in Israel, says it serves about 75,000 customers in about 70 countries, and positions itself mainly for small and midsize companies.

### Who runs SAP in Israel

Public tenders and news reports show SAP at large public bodies, and I worked on an S/4HANA rollout at the Israel Airports Authority myself. Two examples from public sources:

- **Bituach Leumi** published tender T(0008)2026 in October 2026 for a logistics and finance module in its SAP ERP. Bidders must employ at least 50 full-time people with two or more years of S/4HANA experience, across at least three modules such as FI, CO and MM.
- Israel's defense establishment has long run SAP and Oracle side by side. Globes reported as early as 2006 that IDF branch systems were SAP- or Oracle-based, and that a Ministry of Defense system was SAP-based.

### Systems around the ERP

ERP rarely works alone. A typical company also runs:

- **CRM** for sales and customers. Salesforce is the largest, with a 20.0% worldwide share in 2025 according to IDC.
- **BI and reporting** on top of ERP data. Microsoft Power BI again led Gartner's 2025 Magic Quadrant for Analytics and BI Platforms.
- **Interfaces** between all of these, which is where many problems start (see the [interface flowchart](../is-problem-flowchart-stuck-invoice/)).

A functional SAP consultant who understands these neighbors is more useful on a project, because most of the work on a rollout is about data moving in and out of SAP.

### What it means for choosing SAP as a career

- **Fewer employers, bigger projects.** SAP work concentrates at large companies, the public sector and the integrators that serve them. Priority covers much more of the small and midsize market.
- **A deadline that creates work.** SAP's mainstream maintenance for ECC ends at the end of 2027. Extended maintenance runs to the end of 2030 at extra cost, and a paid transition option reaches 2033 under strict conditions. Every customer still on ECC has a migration to plan.
- **Skills that travel.** FI/CO and MM knowledge carries across countries and industries, and the accounting and process logic underneath (three-way match, GR/IR, cost centers) applies to Priority, Oracle and Dynamics as well.
- **The trade-off.** A Priority or Dynamics role can be easier to land at a smaller company, while SAP roles usually ask for more experience but pay more and lead to larger projects.

## How the research was done

- Claude searched for recent Israeli labor-market reports, SAP lifecycle information and public tenders, and read the sources listed below.
- I set the question and the constraints (Israeli market, 2026, my own background), checked the reasoning, and decided what to act on.
- Figures are quoted from the sources as of December 2026. They describe the market, not any one company.

## Sources

- Israel Innovation Authority, Human Capital in Tech survey, August 2026
- Aman Group annual report, via Ynet, June 2026
- Bar-Ilan University, "The Junior Challenge", January 2026
- Israeli Employment Service report, via VIN News, November 25, 2026
- SAPinsider, "SAP support deadlines: 2027, 2030 and 2033"
- Bituach Leumi tender T(0008)2026 page, published October 13, 2026
- CX Today, "Gartner Magic Quadrant for Cloud ERP for Product-Centric Enterprises 2025: The Rundown"
- Priority Software press release on the 2025 Gartner Magic Quadrant, November 5, 2025
- Compare ERP, "Compare the best finance systems in Israel"
- Globes, "IDF retreats from ERP project", December 2006
- Salesforce, IDC CRM market share ranking, June 4, 2026
- CX Today, "Gartner Magic Quadrant for Analytics and BI Platforms 2025: The Rundown"
