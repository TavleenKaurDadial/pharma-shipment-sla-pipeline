WITH shipment_delays AS(
    SELECT 
        shipment_id,
        product_name,
        carrier_name,
        promised_delivery_date,
        actual_delivery_date,
        CAST(
            julianday(actual_delivery_date)-
            julianday(promised_delivery_date)
            AS INTEGER
        ) AS days_delayed
    FROM shipments
)

SELECT 
    shipment_id,
    product_name,
    carrier_name,
    promised_delivery_date,
    actual_delivery_date,
    days_delayed 
FROM shipment_delays
ORDER BY days_delayed DESC 
LIMIT 5;