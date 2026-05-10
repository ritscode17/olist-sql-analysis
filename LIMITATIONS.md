# Limitations & Assumptions

## Data Coverage

- Dataset covers September 2016 to October 2018 — only 2 years of data.
  Longer time horizon would allow stronger cohort and retention analysis.
- September 2018 data is partial and excluded from all time-series analysis.
- No customer demographics available (age, gender, income level, profession).
  Limits behavioral targeting and persona-building recommendations.
- Product names were anonymized with Game of Thrones house names for privacy.
  All analysis is at category level, not individual product level.
- No data on marketing spend, CAC, or acquisition channels.
  Cannot compute true ROI or channel-level performance.

## Customer Identity

- `customer_id` is unique per order, not per customer.
  This is Olist's design — one customer can have multiple customer_ids.
- All customer-level analysis uses `customer_unique_id` throughout.
- A small number of customers may have multiple `customer_unique_id` values
  due to different email registrations at checkout — this slightly
  undercounts true repeat buyers and overstates the one-time buyer rate.

## RFM Segmentation

- Recency is calculated using October 2018 as the reference date
  (the dataset's last known order date), not today's date.
  In a production system, the reference date would update daily.
- NTILE(5) splits the population into equal-size quintiles.
  If data is heavily skewed (e.g. 90% of customers have frequency=1),
  some quintile boundaries become less meaningful.
- Segment boundaries (the CASE thresholds) are heuristic.
  Different thresholds would produce different segment compositions.
  A/B testing would be needed to validate which segments respond
  to which campaigns.

## Delivery Analysis

- Delivery delay is calculated by comparing actual delivery date
  to the estimated date set at order placement.
  If Olist updates estimates mid-transit, delay figures would be overstated.
- Geolocation table has multiple coordinates per zip code prefix.
  Deduplication was not applied — geolocation-based analysis excluded.
- Cancel rate (0.63%) likely understates true order failure rate
  as some orders may be marked "shipped" or "unavailable" rather than canceled.

## Revenue

- All figures are in Brazilian Real (BRL).
  No currency conversion applied — exchange rates varied significantly
  across the 2-year period.
- `payment_value` from the payments table is used as the revenue proxy.
  This includes freight charges — not a clean product-only revenue figure.
- Installment payments (parcelamento) are counted as full payment_value
  at order date, not spread across payment months.

## Repeat Purchase Rate

- The low repeat rate (~3%) may partly reflect the dataset window.
  A customer who bought in Sep 2018 had no time to repeat within the dataset.
  True repeat rate over a longer window would likely be higher.

## What I Would Do With More Data

1. **Customer demographics** — to build proper personas and
   targeted segment strategies beyond RFM
2. **Cancellation reason codes** — currently just a status flag,
   no insight into why orders fail
3. **Competitor pricing data** — for category-level benchmarking
4. **Post-purchase return rates** — not captured in this dataset
5. **Marketing spend by channel** — to compute actual CAC and
   payback period per acquisition source
6. **Longer time horizon** — 5+ years for meaningful cohort retention curves
7. **Seller-level SLA data** — to distinguish carrier delays
   from seller packing/dispatch delays