# Order Processing and Supply Chain Operations Analytics

## SQL Analysis, Power BI Dashboards and Business Insights Report

**Prepared by:** Hasibul Hasan

**Industry:** Industrial Automation and Electrical Equipment

**Company Reference:** Schneider Electric

**Reporting Period:** January–December 2025 order cohort

**Operational follow-up:** Through February 2026

**Inventory and contract assessment date:** 31 December 2025

**Tools:** SQLite, VS Code, Power BI, Power Query, DAX and Excel

**Project Type:** Independent Portfolio Project

---

## 1. Project Overview

This independent portfolio project analyzes end-to-end
order processing, supply chain operations, service contract
management and financial performance within a simulated
European industrial equipment distribution environment
inspired by Schneider Electric.

The project adopts a hybrid data approach, combining
publicly available Schneider Electric product information
with independently generated synthetic operational and
financial datasets.

### 1.1 Real-World Product Data

Publicly available Schneider Electric product catalogue
information was used to establish the product master
dataset for 12 industrial automation and electrical
equipment products.

The following product attributes were sourced from
official Schneider Electric product pages:

- Commercial product references (SKU)
- Brand
- Product families
- Product categories
- Technical specifications
- Official product source URLs

Product categories include programmable logic controllers,
variable speed drives, contactors, motor circuit breakers,
power supplies, pushbuttons and industrial relays.

### 1.2 Simulated Business Data

Synthetic datasets were generated with AI assistance to
simulate European industrial order management and
supply chain operations.

The simulated datasets include:

- 200 customer accounts
- 3,000 customer orders
- 5,458 order lines
- Three operational locations
- Product pricing and standard costs
- Inventory and warehouse stock levels
- 200 product installations
- 200 service contracts
- ERP and CRM transaction records
- Order exceptions and resolution statuses
- Delivery and fulfillment records
- Customer invoices and financial transactions
- Product returns and reverse logistics records

### 1.3 Analytical Scope

The analysis covers customer orders received between
1 January and 31 December 2025, with associated
operational transactions extending into February 2026.

SQL was used to investigate transactional records,
identify operational exceptions, evaluate data quality
and independently validate performance indicators
developed in Power BI.

The project aims to demonstrate practical competencies
in business operations analytics, order management,
financial reconciliation, supply chain performance
monitoring and data-driven decision-making.

### 1.4 Data Disclaimer

This project is an independent educational and portfolio
exercise. It is not affiliated with or endorsed by
Schneider Electric.

All operational transactions, customer records, pricing,
financial results and performance indicators are simulated
and do not represent Schneider Electric's actual
business performance or internal ERP and CRM systems.

## 2. Executive Summary

The analysis covered 3,000 customer orders and 5,458
individual order lines across three simulated European
operational locations.

The company achieved an order completion rate of
94.77%. However, 121 orders remained blocked,
including 36 orders associated with resolved
exception tickets.

Delivery performance represented a significant
operational concern, with an on-time fulfillment
rate of 61.48% and 1,095 delayed deliveries.

Financial analysis identified €34.03 million in
invoiced revenue, a gross margin of 29.83% and
billing accuracy of 98.00%.

Additional investigations identified 35 ERP/CRM
quantity mismatches, 76 pricing discrepancies
and 50 expired service contracts.

The recommended improvement areas include order
validation, exception resolution, system
reconciliation, delivery monitoring and preventive
contract management.

## 3. Business Objectives

- Evaluate customer order processing efficiency.
- Investigate blocked orders and operational exceptions.
- Validate ERP and CRM data consistency.
- Analyze warehouse and delivery performance.
- Assess inventory availability.
- Investigate product return inconsistencies.
- Evaluate pricing and billing accuracy.
- Monitor financial and contract performance.
- Reconcile SQL results with Power BI dashboards.

## 4. Database Overview

The relational SQLite database contains 14 business
tables covering customer, product, operational,
logistics and financial information.

| Table | Records |
|---|---:|
| Products | 12 |
| Customers | 200 |
| Sites | 3 |
| Rates | 12 |
| Inventory | 36 |
| Installations | 200 |
| Contracts | 200 |
| Orders | 3,000 |
| OrderLines | 5,458 |
| SystemMirror | 5,458 |
| Exceptions | 121 |
| Fulfillment | 2,843 |
| Invoices | 2,843 |
| Returns | 203 |

## 4.1 SQL Methodology

The investigation was conducted using SQLite
within Visual Studio Code.

The following SQL techniques were applied:

- SELECT and WHERE
- INNER JOIN and LEFT JOIN
- GROUP BY and ORDER BY
- Aggregate functions
- CASE WHEN expressions
- Common Table Expressions (CTEs)
- Correlated subqueries
- EXISTS and NOT EXISTS
- Date calculations
- Financial reconciliation
- Data validation

## 5. Power BI Dashboards

Three interactive Power BI dashboards were developed to monitor
order processing, supply chain operations and financial performance.
The dashboards support operational decision-making through KPI
monitoring, exception identification and interactive filtering.

### 5.1 Order Management Control Dashboard

**Objective** — Monitor order processing performance, identify
blocked orders and track operational exceptions.

![Order Management Dashboard](<../Dashboards/OrderManagementControlDashboard.gif>)

**Key KPIs**

- Total Orders — 3,000
- Order Completion Rate — 94.77%
- Active Exceptions — 85
- Outstanding Orders — 157
- Blocked Orders — 121
- Pending Orders — 10

**Key Insight** — Blocked orders represented 77.07% of outstanding
orders, making exception resolution a priority for improving
order completion.

**Business Value** — Supports order tracking, exception
prioritization and cross-functional workload management.

---

### 5.2 Supply Chain and Logistics Dashboard

**Objective** — Evaluate delivery performance, inventory
availability, product returns and ERP–CRM data consistency.

![Supply Chain Dashboard](../Dashboards/SupplyChain&LogisticsDashboard.gif)

**Key KPIs**

- Total Deliveries — 2,843
- On-Time Delivery Rate — 61.48%
- Delayed Deliveries — 1,095
- Average Delivery Delay — 3 days
- Available Inventory — 3,505 units
- Return Requests — 203

**Key Insight** — Approximately 38.52% of deliveries were delayed,
indicating a need to investigate fulfillment processes across
warehouses and manufacturing plants.

**Business Value** — Supports delivery monitoring, inventory
control, return management and cross-system data reconciliation.

---

### 5.3 Financial and Contract Performance Dashboard

**Objective** — Assess revenue, profitability, billing accuracy,
pricing discrepancies and service contract validity.

![Financial Dashboard](<../Dashboards/Financial&ContractPerformanceDashboard.gif>) 

**Key KPIs**

- Total Revenue — €34.03 million
- Gross Profit — €10.15 million
- Gross Margin — 29.83%
- Billing Accuracy — 98.00%
- Pricing Discrepancies — 76
- Expired Contracts — 50

**Key Insight** — The simulated operations recorded a gross
margin of 29.83%. Pricing discrepancies and expired contracts
highlighted areas requiring additional validation.

**Business Value** — Supports financial monitoring, pricing
validation, billing reconciliation and contract renewal planning.

---

**Reporting Scope** — All dashboards are based on simulated
transactions for orders placed in 2025. Related fulfillment
and billing activities extend into 2026. Inventory and contract
status are evaluated as of 31 December 2025.

## 6. Order Management

### 6.1 Order Status

**Objective** — Measure completion and identify the main source of backlog.

**SQL Evidence**

![Order Status](<../Results/01 Investigation.png>)

**Key Insight** — Of 3,000 orders, 2,843 were completed (94.77%). Blocked orders accounted for 121 of the 157 outstanding orders (77.07%).

**Recommendation** — Review blocked orders daily and assign each one an owner and a follow-up date.

### 6.2 Blocked Order Reasons

**Objective** — Identify the most frequent reasons for order holds.

**SQL Evidence**

![Blocked Order Reasons](<../Results/02 Investigation.png>)

**Key Insight** — Billing account problems (27), expired contracts (23) and service entitlement issues (21) accounted for 58.68% of the 121 holds.

**Recommendation** — Verify billing accounts and service coverage before confirming orders.

### 6.3 Exception Resolution

**Objective** — Check whether orders remain blocked after ticket resolution.

**SQL Evidence**

![Exception Resolution](<../Results/03 Investigation.png>)

**Key Insight** — Of 121 blocked orders, 85 had active tickets and 36 had resolved tickets.

**Recommendation** — Check the 36 orders for remaining restrictions and obtain any required approvals before release.

### 6.4 ERP and CRM Quantity Reconciliation

**Objective** — Compare order quantities across the two simulated systems.

**SQL Evidence**

![ERP & CRM Reconciliation](<../Results/04 Investigation.png>)

**Key Insight** — Across 35 mismatched lines, ERP recorded 255 units and CRM recorded 220, a net difference of 35 units.

**Recommendation** — Verify each discrepancy against the original customer request before dispatch.

## 7. Supply Chain and Logistics

### 7.1 Delivery Performance by Site

**Objective** — Compare on-time fulfillment across three locations.

**SQL Evidence**

![Delivery Performance](<../Results/05 Investigation.png>)

**Key Insight** — On-time rates ranged from 60.59% at the German plant to 61.96% in Budapest. Brussels recorded 61.91%.

**Recommendation** — Compare product and service orders separately, then investigate scheduling issues common to all three sites.

### 7.2 Delivery Delays

**Objective** — Measure how long overdue deliveries took to arrive.

**SQL Evidence**

![Delivery Delay](<../Results/06 Investigation.png>)

**Key Insight** — The 1,095 late deliveries averaged 2.99 days beyond the promised date. Of these, 384 were more than three days late.

**Recommendation** — Review those 384 records first. Compare dispatch and promised dates to identify orders already late at dispatch.

### 7.3 Inventory Availability

**Objective** — Reconcile available stock at 31 December 2025.

**SQL Evidence**

![Inventory Availability](<../Results/07 Investigation.png>)

**Key Insight** — Of 3,675 units on hand, 170 were reserved and 3,505 were available. Brussels held the fewest available units (1,064).

**Recommendation** — Review demand and supplier lead times for the three Brussels products below the proposed 20-unit threshold.

### 7.4 Return Validation

**Objective** — Check whether each return matches a product on the original order.

**SQL Evidence**

![Return Validation](<../Results/08 Investigation.png>)

**Key Insight** — Of 203 requests, 171 (84.24%) did not match an order line for the returned product. The simulation generated return products independently, limiting the reliability of return rates.

**Recommendation** — Link returns to delivered order lines and investigate unmatched requests before calculating product return rates.

## 8. Financial and Contract Performance

### 8.1 Pricing Differences

**Objective** — Identify product categories with the most quoted price deviations.

**SQL Evidence**

![Picing Differences](<../Results/09 Investigation.png>)

**Key Insight** — Contactors and the two circuit breaker categories accounted for 40 of 76 flagged order lines (52.63%).

**Recommendation** — Check deviations against approved customer pricing and document authorized overrides.

### 8.2 Invoice Reconciliation

**Objective** — Compare each invoice with the total quoted value of its order.

**SQL Evidence**

![Invoice Reconciliation](<../Results/10A Investigation.png>)
![Invoice Reconciliation](<../Results/10B Investigation.png>)

**Key Insight** — Of 2,843 invoices, 2,786 matched (98.00%). Across the 57 discrepancies, billed amounts exceeded quoted totals by €7,022.37 on balance.

**Recommendation** — Verify fees and approved adjustments before treating any difference as overbilling.

### 8.3 Financial Performance

**Objective** — Measure gross profit and margin on invoices for orders placed in 2025.

**SQL Evidence**

![Financial Performance](<../Results/11 Investigation.png>)

**Key Insight** — Invoiced revenue of €34.03 million generated €10.15 million in gross profit at a 29.83% margin. Revenue includes €844,622.67 invoiced in January 2026.

**Recommendation** — Track order and invoice dates separately to ensure accurate monthly revenue reporting and identify potential billing delays.

### 8.4 Contract Expiry

**Objective** — Identify renewal priorities at 31 December 2025.

**SQL Evidence**

![Contract Expiry](<../Results/12 Investigation.png>)

**Key Insight** — Of 200 contracts, 50 had expired. OEM customers had the highest expired share (21 of 64, or 32.81%). Ten active agreements were due to expire within 0–30 days.

**Recommendation** — Assign renewal owners to the ten agreements, starting with the one expiring on the reporting date.

## 9. SQL and Power BI Reconciliation

The following KPIs were independently calculated
using SQL and compared against the corresponding
Power BI dashboard results.

| KPI | SQL | Power BI | Validation |
|---|---:|---:|---|
| Total Orders | 3000 | 3000 | Matched |
| Completed Orders | 2843 | 2843 | Matched |
| Blocked Orders | 121 | 121 | Matched |
| Active Exceptions | 85 | 85 | Matched |
| System Mismatches | 35 | 35 | Matched |
| Total Deliveries | 2843 | 2843 | Matched |
| On-Time Delivery | 61.48% | 61.48% | Matched |
| Available Inventory | 3505 | 3505 | Matched |
| Unmatched Returns | 171 | 171 | Matched |
| Pricing Differences | 76 | 76 | Matched |
| Billing Accuracy | 98.00% | 98.00% | Matched |
| Gross Margin | 29.83% | 29.83% | Matched |
| Expired Contracts | 50 | 50 | Matched |

## 10. Data Limitations

- The operational and financial transactions
  were synthetically generated.

- The product catalogue contains 12 publicly
  sourced Schneider Electric product references.

- Inventory represents a single year-end snapshot.

- The dataset does not contain complete historical
  inventory movements or exception resolution dates.

- Return records contain simulated referential
  integrity inconsistencies.

- Pricing differences require commercial verification
  before classification as confirmed errors.

- ERP and CRM records represent simulated system
  reconciliation scenarios.

- The project does not include access to Schneider
  Electric's internal SAP environment.

- The project is independent and is not affiliated
  with or endorsed by Schneider Electric.

  ## 11. Conclusion

This project demonstrates the application of SQL
and Power BI in customer order management,
supply chain monitoring, financial reconciliation
and operational decision support.

The analysis identified opportunities to strengthen
order validation, exception management, system
reconciliation, delivery monitoring, commercial
controls and service contract administration.

Independent SQL calculations supported the validation
of key Power BI performance indicators.

The findings demonstrate how structured transactional
analysis can support operational transparency,
data integrity and continuous process improvement.
