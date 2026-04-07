WITH driver_stats AS (
    SELECT 
        d.driver_id,
        d.name,
        COUNT(r.ride_id) AS total_rides,
        AVG(d.rating) AS avg_rating,
        COUNT(*) FILTER (WHERE r.status = 'cancelled') * 100.0 / COUNT(*) AS cancellation_rate
    FROM drivers d
    JOIN rides r ON d.driver_id = r.driver_id
    GROUP BY d.driver_id, d.name
)
SELECT *
FROM driver_stats
WHERE total_rides >= 30
  AND avg_rating >= 4.5
  AND cancellation_rate < 5
ORDER BY total_rides DESC
LIMIT 10;
