SELECT 
    ri.rider_id,
    ri.name,
    COUNT(DISTINCT rd.ride_id) AS total_rides
FROM riders ri
JOIN rides rd ON ri.rider_id = rd.rider_id
JOIN payments p ON rd.ride_id = p.ride_id
WHERE p.amount > 0
GROUP BY ri.rider_id, ri.name
HAVING COUNT(DISTINCT rd.ride_id) > 10
   AND SUM(CASE WHEN p.method = 'cash' THEN 1 ELSE 0 END) = 0;
