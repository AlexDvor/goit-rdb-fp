-- DELIMITER //

-- CREATE FUNCTION year_difference(input_year INT)
-- RETURNS INT
-- DETERMINISTIC
-- BEGIN
--     DECLARE start_date DATE;
--     
--     SET start_date = MAKEDATE(input_year,1);
--     
--     RETURN TIMESTAMPDIFF(YEAR, start_date, CURDATE());
-- END //

-- DELIMITER ;


USE pandemic;

SELECT Year, year_difference(Year) AS year_diff
FROM infectious_cases
LIMIT 10;