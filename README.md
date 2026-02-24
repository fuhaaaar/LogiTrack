# LogiTrack — Last Mile Delivery Efficiency Index

## Dashboard Preview

### Overview
![Overview](screenshots/overview.png)

### Zone Deep Dive
![Zone Deep Dive](screenshots/zone_deep_dive.png)

### Cost Intelligence
![Cost Intelligence](screenshots/cost_intelligence.png)

## Problem Statement
Most logistics companies know orders are late. LogiTrack identifies *why* 
certain zones are structurally harder to serve and quantifies the cost impact.

## Key Findings
- Analyzed 10,999 shipment records across 5 warehouse zones
- Zone A classified as Hard tier with highest late rate at 41.35%
- 40.33% overall late delivery rate across all zones
- ₹147K in total discount cost tied to delivery inefficiency
- Hard zones show consistently higher friction scores across all shipment modes

## Methodology
- Data cleaning and feature engineering in Python (Pandas)
- Derived friction score, cost inefficiency index, and efficiency index per zone
- K-Means clustering (K=3, validated with elbow method) to classify zones
- SQL analysis using CTEs, window functions, and CASE WHEN statements
- 3-page Power BI dashboard connected live to MySQL database

## Tech Stack
Python | Pandas | Scikit-learn | MySQL | Power BI

## Dashboard Pages
1. Overview — KPI cards, late rate by zone, order distribution
2. Zone Deep Dive — Friction vs late rate scatter, high friction orders, slicer
3. Cost Intelligence — Discount loss by tier, on-time vs late, cost breakdown
