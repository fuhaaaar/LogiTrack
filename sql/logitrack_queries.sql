Zone performance overview 
USE logitrack;

SELECT 
    zone,
    zone_tier,
    total_orders,
    late_orders,
    late_rate,
    ROUND(avg_care_calls, 2) AS avg_care_calls,
    ROUND(avg_discount, 2) AS avg_discount,
    efficiency_rank
FROM zone_summary
ORDER BY efficiency_rank;


Window function: Rank zones by late rate within each tier
SELECT 
    zone,
    zone_tier,
    late_rate,
    RANK() OVER (PARTITION BY zone_tier ORDER BY late_rate DESC) AS rank_within_tier,
    ROUND(late_rate - AVG(late_rate) OVER (), 2) AS deviation_from_avg
FROM zone_summary;

CTE: Cost leakage summary

WITH late_orders AS (
    SELECT 
        zone,
        zone_tier,
        COUNT(*) AS total_late,
        ROUND(SUM(discount), 2) AS total_discount_lost,
        ROUND(AVG(total_cost), 2) AS avg_cost_per_late_order
    FROM orders
    WHERE on_time = 0
    GROUP BY zone, zone_tier
),
all_orders AS (
    SELECT 
        zone,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY zone
)
SELECT 
    l.zone,
    l.zone_tier,
    a.total_orders,
    l.total_late,
    ROUND(l.total_late * 100.0 / a.total_orders, 2) AS late_pct,
    l.total_discount_lost,
    l.avg_cost_per_late_order
FROM late_orders l
JOIN all_orders a ON l.zone = a.zone
ORDER BY l.total_discount_lost DESC;

CASE WHEN: Classify orders by risk level

SELECT 
    zone,
    zone_tier,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN on_time = 0 AND high_friction = 1 THEN 1 ELSE 0 END) AS high_risk_orders,
    SUM(CASE WHEN on_time = 0 AND cost_leakage = 1 THEN 1 ELSE 0 END) AS cost_leakage_orders,
    SUM(CASE WHEN on_time = 1 AND high_friction = 0 THEN 1 ELSE 0 END) AS smooth_orders,
    ROUND(SUM(CASE WHEN on_time = 0 AND high_friction = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS high_risk_pct
FROM orders
GROUP BY zone, zone_tier
ORDER BY high_risk_pct DESC;

Shipment mode efficiency by zone tier

SELECT 
    zone_tier,
    shipment_mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(CASE WHEN on_time = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS late_rate,
    ROUND(AVG(total_cost), 2) AS avg_cost
FROM orders
GROUP BY zone_tier, shipment_mode
ORDER BY zone_tier, late_rate DESC;



