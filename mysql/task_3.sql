USE pandemic;

SELECT 
    c.entity,
    c.code,
    AVG(ic.Number_rabies) AS avg_rabies,
    MIN(ic.Number_rabies) AS min_rabies,
    MAX(ic.Number_rabies) AS max_rabies,
    SUM(ic.Number_rabies) AS total_rabies

FROM infectious_cases ic
JOIN countries c 
    ON ic.country_id = c.id
WHERE ic.Number_rabies IS NOT NULL
GROUP BY c.entity, c.code
ORDER BY avg_rabies DESC
LIMIT 10;

