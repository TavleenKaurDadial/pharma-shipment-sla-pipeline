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
        ) AS on_time_shipments,
        ROUND(AVG(days_delayed),2) AS average_delay
    FROM shipment_delays
    GROUP BY carrier_name
),
risk_scores AS(
    SELECT 
        carrier_name,
        total_shipments,
        on_time_shipments,
        ROUND(
            100.0 * on_time_shipments/total_shipments
        , 2) AS sla_percentage,
        average_delay,
        ROUND(
            (100-
            (100.0 * on_time_shipments/total_shipments))
            +
            (average_delay * 5)
            ,2) AS risk_score
    FROM carrier_stats
)
SELECT
    carrier_name,
    total_shipments,
    sla_percentage,
    average_delay,
    risk_score,
    CASE
        WHEN risk_score < 10 THEN "Low"
        WHEN risk_score < 25 THEN "Medium"
        WHEN risk_score < 40 THEN "High"
        ELSE "Critical"
    END AS risk_level
FROM risk_scores
ORDER BY risk_score DESC;