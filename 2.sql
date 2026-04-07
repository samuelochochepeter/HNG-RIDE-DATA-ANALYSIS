SELECT COUNT(DISTINCT r.rider_id) AS riders_active_2021_to_2024
FROM riders r
JOIN rides rd ON r.rider_id = rd.rider_id
WHERE EXTRACT(YEAR FROM r.signup_date) = 2021
  AND EXTRACT(YEAR FROM rd.pickup_time) = 2024;
