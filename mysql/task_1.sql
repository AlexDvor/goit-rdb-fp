-- 1 створюємо схему
CREATE SCHEMA IF NOT EXISTS pandemic;

-- 2 вибираємо її
USE pandemic;

-- 3 створюємо таблицю країн
DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(100) NOT NULL,
    code VARCHAR(10) NOT NULL
);

-- 4 заповнюємо таблицю унікальними країнами
INSERT INTO countries (entity, code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;

-- 5 додаємо колонку country_id у таблицю infectious_cases
ALTER TABLE infectious_cases
ADD COLUMN country_id INT;

-- 6 вимикаємо safe mode (щоб UPDATE не блокувався)
SET SQL_SAFE_UPDATES = 0;

-- 7 записуємо id країни у таблицю infectious_cases
UPDATE infectious_cases ic
JOIN countries c
ON ic.Entity = c.entity AND ic.Code = c.code
SET ic.country_id = c.id;

-- 8 створюємо зовнішній ключ
ALTER TABLE infectious_cases
ADD CONSTRAINT fk_country
FOREIGN KEY (country_id)
REFERENCES countries(id);

-- 9 видаляємо поля infectious_cases
ALTER TABLE infectious_cases
DROP COLUMN Entity,
DROP COLUMN Code;

-- 10. знову вмикаємо safe mode (опціонально)
SET SQL_SAFE_UPDATES = 1;