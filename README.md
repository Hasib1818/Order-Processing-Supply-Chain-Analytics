# Order Processing and Supply Chain Operations Analytics

**Independent portfolio project | SQL, SQLite, Power BI, Power Query, DAX and Excel**

An end-to-end analytics case study examining order management, supply chain operations, financial reconciliation and service contract administration in a simulated European industrial equipment distribution environment.

> **Important data disclaimer:** This is an independent educational portfolio project. Operational transactions, customer records, pricing, financial results and performance indicators are synthetic. Product references are based on publicly available Schneider Electric catalogue information. The project is not affiliated with or endorsed by Schneider Electric and does not represent its actual business performance or internal systems.

## Project at a glance

| Area | Scope |
|---|---:|
| Customer accounts | 200 |
| Customer orders | 3,000 |
| Order lines | 5,458 |
| Product references | 12 |
| Operational locations | 3 |
| SQL investigations | 12 |
| Power BI dashboards | 3 |
| Database tables | 14 |

## Business questions

The analysis investigates:

1. How many orders are completed, blocked, booked or pending?
2. What reasons are recorded against blocked orders?
3. Which blocked orders have tickets marked resolved?
4. Where do ERP and CRM order-line quantities differ?
5. How does delivery reliability compare across sites?
6. How late are delayed deliveries?
7. How much inventory is available at the year-end snapshot?
8. Which return requests do not match an original order line?
9. Which product categories have the most quoted-price deviations?
10. Do invoice values reconcile to quoted order-line values?
11. What revenue, cost, gross profit and gross margin were recorded for the 2025 order cohort?
12. Which service contracts had expired or were approaching expiry at year-end?

## Key findings

The figures below describe the simulated dataset only.

- **Order completion:** 2,843 of 3,000 orders were completed (94.77%).
- **Outstanding orders:** 157 remained outstanding, including 121 blocked orders.
- **Delivery performance:** 1,748 of 2,843 fulfillments were on time (61.48%); 1,095 were late.
- **Inventory:** 3,505 units were available after reservations in the 31 December 2025 snapshot.
- **Returns:** 171 of 203 return requests (84.24%) did not match an order/product combination in the original order lines.
- **Pricing:** 76 order lines differed from the simulated standard product rates.
- **Invoice reconciliation:** 2,786 of 2,843 invoices matched (98.00%); the net billed-versus-quoted difference was €7,022.37.
- **Financial performance:** The 2025 order cohort generated €34,032,554.00 in simulated invoiced revenue and €10,153,266.21 in gross profit, a 29.83% gross margin.
- **Contracts:** 50 of 200 contracts were expired at the 31 December 2025 assessment date.

## Power BI dashboards

### 1. Order Management Control

![Order Management Dashboard](dashboards/order-management-dashboard.gif)

Monitors order status, outstanding orders, blocked orders and exception workload.

### 2. Supply Chain and Logistics

![Supply Chain and Logistics Dashboard](dashboards/supply-chain-logistics-dashboard.gif)

Monitors delivery reliability, delays, inventory, returns and system quantity mismatches.

### 3. Financial and Contract Performance

![Financial and Contract Dashboard](dashboards/financial-contract-dashboard.gif)

Monitors invoiced revenue, gross profit, gross margin, billing accuracy, pricing discrepancies and contract expiry.

## Repository structure

```text
order-processing-supply-chain-analytics/
├── README.md
├── database/
│   └── operations.sqlite
├── data/
│   ├── Contracts.csv
│   ├── Customers.csv
│   ├── Exceptions.csv
│   ├── Fulfillment.csv
│   ├── Installations.csv
│   ├── Inventory.csv
│   ├── Invoices.csv
│   ├── Orders.csv
│   ├── Products.csv
│   ├── Sites.csv
│   └── SystemMirror.csv
├── sql/
│   ├── 01.sql
│   ├── ...
│   └── 12.sql
├── dashboards/
│   ├── order-management-dashboard.gif
│   ├── supply-chain-logistics-dashboard.gif
│   └── financial-contract-dashboard.gif
├── results/
│   └── SQL investigation screenshots
└── documentation/
    ├── project-report.md
    └── sql-walkthrough.html
```

## How to run the SQL analyses

1. Download or clone this repository.
2. Open `database/operations.sqlite` using DB Browser for SQLite or another SQLite client.
3. Open a script from the `sql/` folder.
4. Execute the complete query and inspect the result.
5. Compare the output with the corresponding evidence in `results/`.
6. Review `documentation/project-report.md` for the business interpretation and recommendations.

The SQL scripts are written for SQLite. The database is a standalone file; the CSV files are supplied as supporting source datasets.

## Tools and techniques

- **SQL / SQLite:** filtering, joins, aggregations, `CASE`, CTEs, correlated subqueries, `EXISTS` / `NOT EXISTS`, date calculations and reconciliation.
- **Power BI:** interactive KPI dashboards and business performance monitoring.
- **Power Query:** data preparation and transformation.
- **DAX:** analytical measures and KPI calculations.
- **Excel:** supporting data review.

## Data scope and limitations

- The order cohort covers orders placed from 1 January to 31 December 2025.
- Related fulfillment and billing activity can extend into February 2026.
- Inventory and contract status are assessed as of 31 December 2025.
- Inventory is a single year-end snapshot, not a historical movement dataset.
- Return records contain simulated referential-integrity inconsistencies.
- Pricing differences require commercial verification before being classified as errors.
- ERP and CRM records are simulated reconciliation scenarios; they do not establish which system quantity was authorized.
- The dataset does not provide complete exception resolution dates or access to a real SAP environment.
- Invoice reconciliation differences require review of supporting adjustments before being treated as overbilling.

## Project documentation

See [`documentation/project-report.md`](documentation/project-report.md) for the full business report, SQL methodology, findings, recommendations and SQL-to-Power-BI KPI reconciliation.

## Author

**Hasibul Hasan**  
Independent Data Analytics Portfolio Project
