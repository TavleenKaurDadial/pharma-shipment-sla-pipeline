WITH shipment_delays AS(
    SELECT 
        carrier_name,
        CAST(
            julianday(actual_delivery_date)-
            julianday(promised_delivery_date)
            AS INTEGER
        ) AS days_delayed
    FROM shipments
),

carrier_stats AS (
    SELECT 
    carrier_name,
    COUNT(*) AS total_shipments,
    SUM(
        CASE
        WHEN days_delayed = 0 THEN 1
        ELSE 0
        END
    ) AS on_time_shipments

    FROM shipment_delays
    GROUP BY carrier_name
)
SELECT 
    carrier_name,
    total_shipments,
    on_time_shipments,
    ROUND(
        100.0 * on_time_shipments / total_shipments
    ,2) AS sla_percentage
FROM carrier_stats
ORDER BY sla_percentage DESC;


