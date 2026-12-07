# E-Commerce Analytics Pipeline: SQL Server + Power BI

> **97% of customers bought once and never came back.**
> An end-to-end analytics project: six raw files → medallion architecture in SQL Server → star schema → a 9-page Power BI report with every number traceable to its source.

## Table of Contents
- [Overview](#overview)
- [Business Problem](#business-problem)
- [Architecture](#architecture)
- [Data Pipeline](#data-pipeline)
- [Power BI Model and DAX](#power-bi-model-and-dax)
- [Report Pages](#report-pages)
- [Key Findings](#key-findings)
- [Business Impact](#business-impact)
- [Lessons Learned](#lessons-learned)
- [Limitations and Next Steps](#limitations-and-next-steps)
- [Tech Stack](#tech-stack)
- [Repository Structure](#repository-structure)
- [How to Run](#how-to-run)

## Overview

The business sold online and held plenty of data, but it was split across six files: customers, order items, order status, payments, products and reviews. Every manager had a different number, and nobody could answer: **"Are we growing, and where is the risk?"**

This project delivers **one report and one version of the truth** for three audiences:

| Audience | Need |
|---|---|
| CEO | Understand the business in 30 seconds |
| Managers | Explain why a number moved; compare with last month and last year |
| Operations | A daily list of orders to act on |

## Business Problem

- No single definition of revenue
- No shared view of delivery performance
- No way to verify that reported numbers were correct
- Reports were slow to prepare and not comparable

## Architecture

```
Raw files (6 CSVs)
      │
      ▼
┌───────────┐    ┌───────────┐    ┌───────────────────┐    ┌──────────────┐
│  BRONZE   │ →  │  SILVER   │ →  │       GOLD        │ →  │   POWER BI   │
│ raw, as   │    │ cleaned,  │    │ star schema for   │    │ 9-page report│
│ received  │    │ validated │    │ reporting         │    │ + DAX        │
└───────────┘    └───────────┘    └───────────────────┘    └──────────────┘
                     SQL Server (SSMS, T-SQL)
```

### Requirements first
The project started with a **Business Requirements Document (BRD)** covering stakeholders, a KPI dictionary (exact definitions and colour rules), the data model, page layouts and acceptance criteria.

Key definitions:
- **Revenue** = item price on orders that are not cancelled or unavailable; freight is shown separately
- **Customers** are counted by a person-level ID, not the per-order ID
- **Incomplete months** must not drive trends

## Data Pipeline

### Bronze: raw data
The six source files are loaded unchanged. This is the evidence layer: it shows what the source actually said.

### Silver: cleaned and standardised
Each file was profiled. Issues found and how they were handled:

| Issue | Handling |
|---|---|
| Blank row in customers file | Rejected and recorded |
| Customer ID mapped to two different people | Resolved and flagged |
| Repeated review IDs / multiple reviews per order | Kept latest review per order |
| Orders with no line items | Counted, excluded from revenue |
| Payments with zero value, undefined type or zero installments | Flagged as invalid, not deleted |
| Products with no category | Labelled "Unknown" |
| Category names in Portuguese | Translated |
| Inconsistent date formats | Standardised |
| Delivered orders with no delivery date | Flagged as inconsistent |

**Guiding rule: flag, don't silently delete.** Suspicious-but-possibly-valid rows are marked and kept. Clearly broken rows are rejected and logged.

### Gold: star schema
- **Facts:** orders, order items, payments, reviews
- **Dimensions:** customers, products, dates, order status, time of day
- The customer dimension is built at **person level**: ~99,400 order-level rows became ~96,100 real customers.

### Reconciliation

| Layer | Rows |
|---|---|
| Bronze | ~547,600 |
| Silver | ~547,000 |
| Gold | ~543,700 |
| Rejected (recorded) | 552 |

Every row is accounted for. This data also powers the Data Quality page in the report.

## Power BI Model and DAX

- Connects **only to the gold layer**
- One-to-many, single-direction relationships (no bi-directional links)
- Key columns hidden; date table properly marked
- All measures live in one dedicated measures table, organised in folders

**Measures include:** revenue, orders, average order value, items per order, MoM and YoY change, cancellation %, on-time delivery %, average delivery days, active customers, repeat customer %, customer lifetime value, total paid, collection gap %, average rating, review rate.

**Dynamic titles:** headline sentences are calculated in DAX and respond to filters, so the dashboard states the answer first and the detail second.

## Report Pages

| # | Page | Question answered |
|---|---|---|
| 1 | Executive Summary | Are we growing, and where is the risk? |
| 2 | Sales Performance | When do we sell, and are we growing faster than last year? |
| 3 | Product & Category | What drives revenue; what to promote or drop? |
| 4 | Customer Insights | Who are the best customers, and do they return? |
| 5 | Orders & Fulfilment | Where do orders get stuck or lost? |
| 6 | Payments | Are we collecting what we sell? |
| 7 | Reviews & Satisfaction | Are customers happy; which products hurt us? |
| 8 | Operations Detail | Daily action list of orders to follow up |
| 9 | Data Quality | Can we trust the numbers? |

Every page uses the same layout: headline sentence, KPI cards with change arrows, one trend chart, two or three breakdowns, and an insight box.

**Power BI features used:** page navigator, date and state slicers, drill-through, KPI cards with conditional colours, DAX dynamic titles, Pareto, treemap, funnel, cohort matrix, waterfall, combo and scatter charts, an operational action list, and a data-quality page.

**Design rules:** one brand colour; green for good, red for bad; few colours overall; arrows/icons so meaning never depends on colour alone.

## Key Findings

- **Growth has stalled.** Monthly revenue has been flat at ~0.85–1.0M since early 2025 and fell ~14% from May to August, despite strong year-over-year growth.
- **Customers don't come back.** Only 3.1% ordered more than once (1.03 orders per customer on average).
- **Delivery drives satisfaction.** ~97% of orders were delivered, but ~8% arrived late. Late orders averaged 2.6 stars vs 4.2 for on-time. The slowest stage was the last leg (carrier to customer), at about a week.
- **Revenue is concentrated.** One state brings ~42% of revenue and three states ~two thirds. 16 of 70+ categories deliver 80% of revenue.
- **Baskets are small.** ~1.1 items per order; fewer than 1 in 10 orders has more than one item.
- **Collection is healthy.** Payments came within ~1% of the amount billed.

## Business Impact

- **Faster decisions:** the CEO sees the position on one page.
- **Better use of spend:** shift budget from acquisition toward retention, such as repeat-purchase offers for first-time buyers.
- **Protected reviews:** improving last-mile delivery directly lifts ratings (late deliveries cost ~1.6 stars).
- **Daily action:** operations gets a flagged list of orders to fix today.
- **Trust:** one definition per KPI, with full lineage from raw data to dashboard.
- **Risk awareness:** visible dependence on one state and a handful of categories.

## Lessons Learned

1. **Definitions matter more than visuals.** Agreeing what "revenue", "active customer" and "on time" mean took more time than choosing charts.
2. **Clean data where it belongs.** Layered cleaning in SQL keeps Power BI simple and fast, and problems can be found by comparing layers.
3. **Show the limits.** There was no cost, returns or payment-status data. Proxies were clearly labelled and the rest went on a "next phase" list.
4. **Review your own work like a critic.** Self-review caught an unfinished month crashing a line chart to zero, a chart with the wrong measure, and text referencing the wrong year.

## Limitations and Next Steps

**Current limitations:** no cost data (so no profit analysis), no returns data, no payment status field.

**Planned:**
- Targets, so every KPI shows good vs bad
- Row-level security (managers see only their category or region)
- Tooltip pages with 12-month context
- Cost dataset for profit analysis
- Forecasting once history is long enough

## Tech Stack

SQL Server (SSMS) · Medallion architecture · Star schema modelling · Power Query · Power BI Desktop · DAX. RLS

## Repository Structure

> Adjust to match your actual repo.

```
├── docs/
│   └── BRD.md                  # Business requirements document and KPI dictionary
├── data/
│   └── raw/                    # Source files (or link to dataset)
├── sql/
│   ├── 01_bronze/              # Raw table creation and load scripts
│   ├── 02_silver/              # Cleaning and validation scripts
│   └── 03_gold/                # Star schema (facts and dimensions)
├── powerbi/
│   └── report.pbix             # Power BI report
├── screenshots/                # Report page images
└── README.md
```

## How to Run

1. **Create the database** in SQL Server and run the scripts in order: bronze → silver → gold.
2. **Load the six source files** into the bronze tables.
3. **Verify row counts** at each layer against the reconciliation table above.
4. **Open the `.pbix`** in Power BI Desktop and point the data source to your SQL Server instance (gold schema).
5. **Refresh** the model.

## Author

Rudra Prakash Das·linkedin.com/in/rudra-prakash-das

*Feedback welcome: what would you want to see on a CEO page?*
