CREATE VIEW analytic.store_profit AS
WITH bounds AS (
    SELECT
        DATE '2025-01-01' AS period_start,
        (SELECT MAX(order_time)::date FROM analytic.fact_orders) AS period_end
),
completed_orders AS (
    SELECT
        order_id,
        store_key,
        gross_amount - discount_amount AS food_revenue
    FROM analytic.fact_orders
    WHERE order_status = 'Completed'
),
order_agg AS (
    SELECT
        store_key,
        COUNT(*) AS order_count,
        SUM(food_revenue) AS revenue
    FROM completed_orders
    GROUP BY store_key
),
profit_agg AS (
    SELECT
        co.store_key,
        SUM(oi.line_profit) AS gross_profit
    FROM completed_orders co
    JOIN analytic.fact_order_items oi ON oi.order_id = co.order_id
    GROUP BY co.store_key
),
delivery_agg AS (
    SELECT
        d.store_key,
        SUM(d.delivery_cost) AS delivery_cost
    FROM analytic.fact_delivery d
    JOIN completed_orders co ON co.order_id = d.order_id
    GROUP BY d.store_key
)
SELECT
    s.store_key,
    s.store_name,
    s.store_type,
    s.city,
    s.opening_date,
    m.months_open,
    s.monthly_rent,
    m.months_open * s.monthly_rent AS total_rent,
    COALESCE(o.order_count, 0) AS order_count,
        ROUND(COALESCE(o.revenue, 0)::numeric, 2) AS revenue,
    ROUND(COALESCE(p.gross_profit, 0)::numeric, 2) AS gross_profit,
    ROUND(COALESCE(dl.delivery_cost, 0)::numeric, 2) AS delivery_cost,
    ROUND((
        COALESCE(p.gross_profit, 0)
        - COALESCE(dl.delivery_cost, 0)
        - (m.months_open * s.monthly_rent)
    )::numeric, 2) AS net_profit,
    ROUND((
        (COALESCE(p.gross_profit, 0)
         - COALESCE(dl.delivery_cost, 0)
         - (m.months_open * s.monthly_rent))
        / NULLIF(o.revenue, 0) * 100
    )::numeric, 2) AS margin_pct
FROM analytic.dim_store s
CROSS JOIN bounds b
CROSS JOIN LATERAL (
    SELECT GREATEST(0,
        (EXTRACT(YEAR FROM b.period_end) - EXTRACT(YEAR FROM GREATEST(s.opening_date, b.period_start))) * 12
        + EXTRACT(MONTH FROM b.period_end) - EXTRACT(MONTH FROM GREATEST(s.opening_date, b.period_start))
        + 1
    )::int AS months_open
) m
LEFT JOIN order_agg o ON o.store_key = s.store_key
LEFT JOIN profit_agg p ON p.store_key = s.store_key
LEFT JOIN delivery_agg dl ON dl.store_key = s.store_key;
