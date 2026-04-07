WITH driver_activity AS (
    SELECT
        driver_id,
        COUNT(ride_id) AS total_rides,
        DATE_PART('month', AGE(MAX(pickup_time), MIN(pickup_time))) + 
        12 * DATE_PART('year', AGE(MAX(pickup_time), MIN(pickup_time))) AS active_months
    FROM rides
    WHERE status = 'completed'
    GROUP BY driver_id
)
SELECT 
    d.name AS driver_name,
    (total_rides / NULLIF(active_months, 0))::NUMERIC(10,2) AS avg_rides_per_month
FROM driver_activity da
JOIN drivers d ON da.driver_id = d.driver_id
ORDER BY avg_rides_per_month DESC
LIMIT 5;
