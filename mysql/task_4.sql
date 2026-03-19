
USE pandemic;

SELECT 
    Year,
    MAKEDATE(Year,1) AS start_of_year,
    CURDATE() AS today_date,
    TIMESTAMPDIFF(YEAR, MAKEDATE(Year,1), CURDATE()) AS year_difference
FROM infectious_cases
LIMIT 10;
