# Olist E-Commerce: Business Analysis with SQL

A SQL-driven business case study analyzing 100,000+ orders from Olist,
a Brazilian e-commerce marketplace, between 2016 and 2018.

## Project Overview

This project investigates four core business questions:

1. Where is the business growing — and where is it leaking revenue?
2. Who are the most valuable customers, and how do we keep them?
3. Which sellers and categories underperform on delivery and reviews?
4. What does customer retention actually look like over time?

## Tech Stack

- **Database:** PostgreSQL 16
- **SQL Editor:** DBeaver 26
- **Version Control:** Git + GitHub
- **Dataset:** 9 tables · ~100K orders · ~99K customers · ~3K sellers · 2016–2018

## Data Model

![Schema](./data_model.png)

The central table is `olist_orders_dataset`. All other tables connect
via `order_id`, `customer_id`, `product_id`, or `seller_id`.

> Key insight: `customer_id` is unique per order, not per customer.
> All customer-level analysis uses `customer_unique_id` throughout.

## Key Findings

1. **Revenue grew 1,900x** — from R$422 (Sep 2016) to R$827,003
   (Aug 2018) in under 2 years
2. **São Paulo dominates** — SP state alone drives ~42% of total
   revenue; top 3 states account for ~65%
3. **97% delivery success rate** — canceled orders are under 1%
   of all transactions
4. **Repeat purchase rate is extremely low** — the vast majority
   of customers buy only once from Olist
5. **Top 10% of customers drive ~30% of revenue** — classic
   Pareto concentration
6. **At Risk customers are priority #1** — 24% of the customer
   base accounts for 34% of total revenue but hasn't purchased recently
7. **Champions spend 60x more** — avg R$310 vs R$5 for
   Recent Customers
8. **Late delivery tanks reviews** — orders 7+ days late score
   1.69 out of 5 vs 4.32 for early deliveries
9. **Northern states wait 3x longer** — Roraima averages ~29
   days to delivery vs São Paulo at ~8 days
10. **Worst sellers have 30–50% late delivery rate** — directly
    correlated with the lowest review scores in the dataset

## Business Recommendations

1. **Launch a win-back campaign** for the At Risk segment —
   24% of customers, 34% of revenue, highest ROI opportunity
2. **Improve delivery SLA** in northern states — 3x longer wait
   times are a structural disadvantage
3. **Flag and review sellers** with >30% late delivery rate before
   they damage brand trust further
4. **Build a loyalty program** for Champions to protect the R$310
   average spend from churn
5. **Set realistic delivery estimates** — the review score gap
   between early and late delivery is 2.6 points

## Repository Structure

```
olist-sql-analysis/
├── README.md
├── LIMITATIONS.md
├── learnings.md
├── data_model.png
└── queries/
    ├── 01_foundations/
    │   ├── 01_total_revenue_by_month.sql
    │   ├── 02_average_order_value.sql
    │   ├── 03_top_categories_by_revenue.sql
    │   ├── 04_order_status_breakdown.sql
    │   ├── 05_avg_delivery_time.sql
    │   ├── 06_payment_type_distribution.sql
    │   ├── 07_revenue_by_state.sql
    │   └── 08_top_sellers_by_revenue.sql
    ├── 02_customers/
    │   ├── 09_new_vs_returning.sql
    │   ├── 10_repeat_purchase_rate.sql
    │   ├── 11_top_customers_by_spend.sql
    │   ├── 12_customer_concentration.sql
    │   └── 13_rfm_segmentation.sql
    └── 03_operations/
        ├── 14_late_delivery_rate.sql
        ├── 15_delivery_delay_by_state.sql
        ├── 16_worst_sellers.sql
        └── 17_delay_vs_review_score.sql
```

## Methodology Notes

- All revenue figures in Brazilian Real (BRL)
- Filtered to `order_status = 'delivered'` unless otherwise noted
- Time series capped at August 2018 (September 2018 has partial data)
- Customer counts use `customer_unique_id`, not `customer_id`
- RFM recency calculated from October 2018 (dataset end date)

## Limitations

See [LIMITATIONS.md](./LIMITATIONS.md) for full details including
data coverage gaps, RFM assumption notes, and what I would
do differently with more data.

## What's Next

- Power BI dashboard built on top of these SQL queries
- Customer churn prediction model in Python
- A/B testing framework for delivery estimate accuracy

## Author

**Ritinder Kaur** · [GitHub](https://github.com/ritscode17)
