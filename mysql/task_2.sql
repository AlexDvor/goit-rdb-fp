 USE pandemic;
 
-- додаємо колонку для зв'язку з таблицею countries
ALTER TABLE infectious_cases
ADD COLUMN country_id INT;

-- вимикаємо safe update mode
SET SQL_SAFE_UPDATES = 0;

-- заповнюємо country_id
UPDATE infectious_cases ic
JOIN countries c
ON ic.Entity = c.entity AND ic.Code = c.code
SET ic.country_id = c.id;

-- створюємо зовнішній ключ
ALTER TABLE infectious_cases
ADD CONSTRAINT fk_country
FOREIGN KEY (country_id)
REFERENCES countries(id);

-- видаляємо дублюючі поля
ALTER TABLE infectious_cases
DROP COLUMN Entity,
DROP COLUMN Code;

SET SQL_SAFE_UPDATES = 1;