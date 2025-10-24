USE pharmacy;

-- Найти заказы от user 1, вывести имя покупателя и названия препаратов, которые он заказал

SELECT u.name,
	o.id AS 'order', 
	d.name AS 'drug name',
	d.recipe
FROM users AS u 
	JOIN orders AS o ON o.user_id = u.id
	JOIN orders_products AS op ON op.order_id = o.id
	JOIN drugs AS d ON op.drug_id = d.id  
WHERE o.user_id = 1;

-- Вывести тип скидки и количество покупателей имеющих эту скидку, сгрупировать по типу скидки

SELECT da.type_discount AS 'Type discount',
count(du.discounts_amount_id) AS 'Count'
FROM discounts_amount AS da 
	JOIN discount_user AS du ON da.id = du.discounts_amount_id
GROUP BY du.discounts_amount_id;

-- Представление, которое выдает аналоги. В первых двух столбцах id и название препарата, которому ищем аналоги, 
-- далее название группы лекарств, а последние 2 столбца id и название аналога 

CREATE OR REPLACE VIEW analogue AS
	SELECT d.id AS drug_number,
		d.name AS drug_name,
		ag.name AS groupe_name,
		da.id AS analogue_number,
		da.name AS analogue_name		
	FROM analogues_drug AS ad 
		JOIN drugs AS d ON d.id = ad.drug_id 
		JOIN analogues_group AS ag ON ag.id = ad.analogues_group_id
		JOIN analogues_drug AS ada ON ada.analogues_group_id = ad.analogues_group_id
		JOIN drugs AS da ON da.id = ada.drug_id   
	WHERE 
		da.id != d.id;
	
SELECT * FROM analogue;

-- Представление, выводящее данные о покупателях со скидками и тип их скидки

CREATE OR REPLACE VIEW users_with_discount AS
	SELECT u.id,
		u.name,
		u.birthday_at,
		da.type_discount 		
	FROM users AS u 
		JOIN discount_user AS du ON du.user_id = u.id
		JOIN discounts_amount AS da ON da.id = du.discounts_amount_id;
	
SELECT * FROM users_with_discount;
	
-- Функция, которая выводит наименьшую стоимость препарата среди всех аптек

DROP FUNCTION IF EXISTS min_price_drug;

DELIMITER //
CREATE FUNCTION min_price_drug(drug_id BIGINT)
RETURNS INT READS SQL DATA
BEGIN 
	DECLARE min_price BIGINT DEFAULT '1000000000';
	DECLARE price_id BIGINT;
	SET price_id = (
		SELECT pd.id FROM price_drug AS pd
		ORDER BY id DESC LIMIT 1);
	WHILE price_id > 0 DO 
		IF drug_id IN (SELECT pd.drug_id FROM price_drug AS pd WHERE pd.id = price_id) 
			AND price_id IN (SELECT pd.id FROM price_drug AS pd WHERE pd.id = price_id) THEN 
			IF (SELECT pd.price FROM price_drug AS pd WHERE pd.id = price_id) < min_price THEN 
				SET min_price = (SELECT pd.price FROM price_drug AS pd WHERE pd.id = price_id);
			END IF;
		END IF;
		SET price_id = price_id - 1;
	END WHILE;
	RETURN min_price;
END//
DELIMITER ;

SELECT min_price_drug(2);

-- Процедура, проверяющая наличие товара в определенной аптеке и, 
-- если товара нет, предлагает аналог, аптеку, в которой он имеется, и его количество

DROP PROCEDURE IF EXISTS availability_drug_in_pharmacy;

DELIMITER //
CREATE PROCEDURE availability_drug_in_pharmacy(drug_id BIGINT, pharmacy_id BIGINT)
BEGIN 
	DECLARE analogue_id BIGINT;
	SET analogue_id = (SELECT analogue_number FROM analogue WHERE drug_id = drug_number LIMIT 1);
	IF pharmacy_id = (SELECT ad.pharmacy_id FROM availability_drug AS ad WHERE ad.drug_id = drug_id) 
		AND (SELECT ad.value FROM availability_drug AS ad WHERE ad.drug_id = drug_id) = 0 THEN 
		(SELECT DISTINCT ana.analogue_name,
			ad.pharmacy_id,
			ad.value 	
		FROM analogue AS ana
			JOIN availability_drug AS ad
			ON ana.analogue_number = ad.drug_id  
		WHERE ana.analogue_number = analogue_id AND ad.value > 0);
	ELSE (SELECT 'Препарат имеется в наличие');
	END IF;
END//
DELIMITER ;

CALL availability_drug_in_pharmacy(7, 7);

CALL availability_drug_in_pharmacy(9, 9);

	
	-- Триггер для нахождения даты рождения "из будущего"

DROP TRIGGER IF EXISTS user_age_insert;

DELIMITER //
CREATE TRIGGER user_age_insert BEFORE INSERT ON users
FOR EACH ROW
BEGIN 
    IF NEW.birthday_at > CURRENT_DATE() THEN
        SET NEW.birthday_at = CURRENT_DATE();
    END IF;
END//
DELIMITER ;

INSERT users(name, birthday_at, availability_discont)
VALUES ('Andrew', '2028-09-09', 1);
