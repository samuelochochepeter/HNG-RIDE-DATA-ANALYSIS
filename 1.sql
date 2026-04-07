SELECT 
    r.ride_id,
    d.name AS driver_name,
    ri.name AS rider_name,
    r.pickup_city,
    r.dropoff_city,
    r.distance_km,
    p.method AS payment_method
FROM rides r
JOIN drivers d ON r.driver_id = d.driver_id
JOIN riders ri ON r.rider_id = ri.rider_id
JOIN payments p ON r.ride_id = p.ride_id
WHERE r.status = 'completed' AND p.amount > 0
ORDER BY r.distance_km DESC
LIMIT 10;
