# Order Processing & Supply Chain Operations Analytics

### A Schneider Electric–Inspired Business Case Study

**SQL | SQLite | Power BI | Power Query | DAX | Excel**  
*Independent Portfolio Project | Industrial Automation & Electrical Equipment*

> **Project disclaimer:** This is an independent educational portfolio project inspired by Schneider Electric's industrial automation and electrical equipment business. Publicly available Schneider Electric product references were used, while all operational transactions, customer records, pricing, financial results and performance indicators are synthetically generated. This project is not affiliated with, sponsored by or endorsed by Schneider Electric, and does not represent its actual business performance or internal systems.

---

## Project Overview

This project analyzes end-to-end order processing, supply chain operations, service contract management and financial performance within a simulated European industrial equipment distribution environment.

The project combines publicly available product catalogue information with independently generated synthetic operational and financial datasets. SQL and SQLite are used to investigate transactional records, identify exceptions and validate performance indicators. Three Power BI dashboards present the findings for operational and management review.

## Project at a Glance

| Project dimension | Scope |
|---|---:|
| Customer accounts | 200 |
| Customer orders | 3,000 |
| Order lines | 5,458 |
| Product references | 12 |
| Operational locations | 3 |
| Relational database tables | 14 |
| SQL investigations | 12 |
| Power BI dashboards | 3 |

**Reporting scope:** Orders placed between 1 January and 31 December 2025. Related fulfillment and billing activity extends into February 2026. Inventory and contract status are assessed as of 31 December 2025.

## Business Objectives

- Evaluate customer order-processing efficiency and outstanding orders.
- Investigate blocked orders, recorded exception reasons and resolution status.
- Validate order quantity consistency across simulated ERP and CRM records.
- Analyze delivery reliability and delay duration across operational sites.
- Assess year-end inventory availability.
- Validate return requests against original order lines.
- Investigate quoted-price differences and invoice reconciliation.
- Measure revenue, cost, gross profit and gross margin for the 2025 order cohort.
- Identify expired and soon-to-expire service contracts.
- Independently reconcile SQL calculations with Power BI dashboard KPIs.

## Tools and Technologies

| Area | Tools / techniques |
|---|---|
| Database | SQLite |
| Querying and analysis | SQL, joins, aggregations, CTEs, subqueries, `CASE`, `EXISTS`, `NOT EXISTS` |
| Business intelligence | Power BI |
| Data preparation | Power Query |
| Measures and KPIs | DAX |
| Supporting analysis | Excel |
| Development environment | Visual Studio Code |

## Power BI Dashboards

The project includes three interactive dashboards covering order management, supply chain operations and financial performance.

### 1. Order Management Control Dashboard

![Order Management Dashboard](</Dashboards/OrderManagementControlDashboard.gif>)

**Focus areas**
- Total orders and order completion rate
- Outstanding, blocked and pending orders
- Recorded exception reasons
- Exception status and assigned-team workload

**Key finding:** 2,843 of 3,000 orders were completed (94.77%). The 121 blocked orders represented 77.07% of the 157 outstanding orders.

### 2. Supply Chain and Logistics Dashboard

![Supply Chain and Logistics Dashboard](</Dashboards/SupplyChain&LogisticsDashboard.gif>)

**Focus areas**
- Delivery performance by operational site
- Delayed deliveries and delay duration
- Inventory availability
- Return request validation
- ERP–CRM quantity mismatches

**Key finding:** 1,748 of 2,843 fulfillments were on time (61.48%); 1,095 were delayed. The year-end inventory snapshot showed 3,505 available units after reservations.

### 3. Financial and Contract Performance Dashboard

![Financial and Contract Performance Dashboard](</Dashboards/Financial&ContractPerformanceDashboard.gif>)

**Focus areas**
- Invoiced revenue, cost and gross profit
- Gross margin
- Invoice billing accuracy
- Quoted-price differences
- Service contract expiry

**Key finding:** The 2025 order cohort generated €34,032,554.00 in simulated invoiced revenue and €10,153,266.21 in gross profit, representing a 29.83% gross margin.

## SQL Investigations

Twelve SQL investigations were developed and executed in SQLite.

| No. | Investigation | Main analytical focus |
|---:|---|---|
| 01 | Order Status | Order completion and outstanding portfolio |
| 02 | Blocked Order Reasons | Recorded reasons associated with blocked orders |
| 03 | Exception Resolution | Blocked orders with open, in-progress or resolved tickets |
| 04 | ERP–CRM Reconciliation | Order-line quantity differences between systems |
| 05 | Delivery Reliability by Site | On-time and late fulfillment by location |
| 06 | Delivery Delay Analysis | Average, maximum and extended delivery delays |
| 07 | Inventory Availability | On-hand, reserved and available stock |
| 08 | Return Validation | Return requests without an original order/product match |
| 09 | Pricing Differences | Quoted unit prices compared with simulated standard rates |
| 10 | Invoice Reconciliation | Invoice values compared with quoted order-line values |
| 11 | Financial Performance | Revenue, cost, gross profit and gross margin |
| 12 | Contract Expiry | Expired and soon-to-expire service contracts |

The `sql/` directory contains the individual SQL scripts. Corresponding execution evidence is available in `results/`.

## Key Business Findings

All figures below describe the simulated project dataset only.

| Area | Finding |
|---|---|
| Order management | 121 blocked orders; 85 associated tickets were active and 36 were marked resolved |
| Blocked order reasons | Billing account problems (27), expired service contracts (23) and service entitlement issues (21) were the most frequent recorded labels |
| ERP–CRM consistency | 35 order lines had quantity mismatches; ERP recorded 255 units and CRM 220 on those lines |
| Delivery | 1,095 of 2,843 fulfillments were late; late deliveries averaged 2.99 days beyond the promised date |
| Inventory | 3,505 units were available after 170 reserved units were deducted from 3,675 units on hand |
| Returns | 171 of 203 return requests (84.24%) did not match an order/product combination in the original order lines |
| Pricing | 76 order lines differed from the simulated standard product rates |
| Invoice reconciliation | 2,786 of 2,843 invoices matched (98.00%); the net billed-versus-quoted difference across flagged invoices was €7,022.37 |
| Financial performance | €34.03 million simulated invoiced revenue; €10.15 million gross profit; 29.83% gross margin |
| Contracts | 50 of 200 contracts were expired at the 31 December 2025 assessment date |

## Business Recommendations

1. Review blocked orders regularly and assign an accountable owner and follow-up date.
2. Verify billing accounts, service entitlements and contract validity before order confirmation.
3. Reconcile ERP and CRM quantities against the original customer request before dispatch.
4. Investigate delayed deliveries and compare product and service fulfillment separately.
5. Review demand and supplier lead times before replenishing low-stock items.
6. Link return requests to delivered order lines before calculating return rates.
7. Check quoted-price differences against approved customer terms before classifying them as errors.
8. Review supporting adjustments before treating invoice discrepancies as overbilling.
9. Track order dates and invoice dates separately when reporting financial performance.
10. Assign renewal owners to contracts approaching expiry.

## SQL and Power BI KPI Validation

Key indicators were independently calculated in SQL and compared with the corresponding Power BI dashboard results. The project report records matching results for:

- Total orders and completed orders
- Blocked orders and active exceptions
- ERP–CRM system mismatches
- Total deliveries and on-time delivery rate
- Available inventory
- Unmatched returns
- Pricing differences and billing accuracy
- Gross margin and expired contracts

See [`documentation/project-report.md`](documentation/project-report.md) for the KPI reconciliation table and detailed analysis.

## Repository Structure

```text
order-processing-supply-chain-analytics/
├── README.md
├── Database/
│   └── Operations.Sqlite
├── Data/
│   ├── Contracts.csv
│   ├── Customers.csv
│   ├── Exceptions.csv
│   ├── Fulfillment.csv
│   ├── Installations.csv
│   ├── Inventory.csv
│   ├── Invoices.csv
│   ├── OrdersLines.csv
│   ├── Orders.csv
│   ├── Product_Master.csv
│   ├── Products.csv
│   ├── Rates.csv
│   ├── Returns.csv
│   ├── Sites.csv
│   └── SystemMirror.csv
├── SQL/
│   ├── 01.sql
│   ├── 02.sql
│   ├── 03.sql
│   ├── 04.sql
│   ├── 05.sql
│   ├── 06.sql
│   ├── 07.sql
│   ├── 08.sql
│   ├── 09.sql
│   ├── 10.sql
│   ├── 11.sql
│   └── 12.sql
├── Dashboards/
│   ├── OrderManagementControlDashboard.gif
│   ├── SupplyChain&LogisticsDashboard.gif
│   └── Financial&ContractPerformanceDashboard.gif
├── Results/
│   └── 01 Investigation.png
│   ├── 02 Investigation.png
│   ├── 03 Investigation.png
│   ├── 04 Investigation.png
│   ├── 05 Investigation.png
│   ├── 06 Investigation.png
│   ├── 07 Investigation.png
│   ├── 08 Investigation.png
│   ├── 09Investigation.png
│   ├── 10A Investigation.png
│   ├── 10B Investigation.png
│   ├── 11 Investigation.png
│   └── 12 Investigation.png
└── Documentation/
│   └── report.md
```

## How to Run the SQL Analyses

1. Clone or download this repository.
2. Open `database/operations.sqlite` using DB Browser for SQLite or another SQLite-compatible client.
3. Open a script from the `sql/` directory.
4. Execute the complete SQL statement and inspect the output.
5. Compare the output with the corresponding screenshot in `results/`.
6. Review `documentation/project-report.md` for the business interpretation, limitations and recommendations.

The scripts are written for SQLite. The database is a standalone file; the CSV files are included as supporting source datasets.

## Data Limitations and Interpretation

- Operational and financial transactions are synthetically generated.
- Product catalogue references are based on publicly available product information.
- Inventory represents a single year-end snapshot, not historical stock movements.
- Return records contain simulated referential-integrity inconsistencies; return-rate conclusions are therefore limited.
- Pricing differences are review flags, not confirmed commercial errors.
- ERP and CRM records represent simulated reconciliation scenarios and do not establish which quantity was authorized.
- Complete exception resolution dates are not available.
- The project does not use or provide access to Schneider Electric's internal SAP, ERP or CRM systems.
- Invoice differences require review of supporting adjustments before being treated as overbilling.

## Conclusion

This project demonstrates an end-to-end application of SQL and Power BI to order management, supply chain operations, financial reconciliation and service contract monitoring. It identifies opportunities to strengthen order validation, exception handling, system data consistency, delivery monitoring, commercial controls and contract administration.

## Project Documentation and Evidence

- **Full business report:** [`Documentation/project-report.md`](Documentation/Report.md)
- **SQL scripts:** [`SQL/`](SQL/)
- **SQLite database:** [`Database/Operations.sqlite`](Database/Operations.sqlite)
- **Dashboard previews:** [`Dashboards/`](Dashboards/)
- **SQL execution evidence:** [`Results/`](Results/)

## Author

**Hasibul Hasan**  
Independent Data Analytics Portfolio Project
