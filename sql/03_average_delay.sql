WITH shipment_delays AS(
    SELECT 
        carrier_name,
        CAST(
            julianday(actual_delivery_date)-
            julianday(promised_delivery_date)
            AS INTEGER
        ) AS days_delayed
    FROM shipments
)

SELECT 
    carrier_name,
    ROUND(AVG(days_delayed),2) AS average_delay
FROM shipment_delays
GROUP BY carrier_name
ORDER BY average_delay DESC;