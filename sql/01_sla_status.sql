WITH shipment_delays AS (SELECT
    shipment_id,
    product_name,
    carrier_name,
    promised_delivery_date,
    actual_delivery_date,

    CAST (
        julianday(actual_delivery_date)-
        julianday(promised_delivery_date)
        AS INTEGER
    ) AS days_delayed

FROM shipments
)
SELECT 
    *,
    CASE 
    WHEN days_delayed > 0 THEN "SLA VIOLATION"
    ELSE "ON TIME"
    END AS compliance_status
FROM shipment_delays;