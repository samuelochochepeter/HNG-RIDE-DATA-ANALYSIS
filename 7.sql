SELECT *
FROM (
    SELECT 
        d.city,
        d.name AS driver_name,
        SUM(p.amount) AS total_revenue,
        RANK() OVER (PARTITION BY d.city ORDER BY SUM(p.amount) DESC) AS rank
    FROM rides r
    JOIN drivers d ON r.driver_id = d.driver_id
    JOIN payments p ON r.ride_id = p.ride_id
    WHERE p.amount > 0
    GROUP BY d.city, d.name
) ranked
WHERE rank <= 3
ORDER BY city, rank;
