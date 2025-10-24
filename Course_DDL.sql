DROP DATABASE IF EXISTS pharmacy;
CREATE DATABASE pharmacy;
USE pharmacy;

DROP TABLE IF EXISTS drugs;
CREATE TABLE drugs (
	id SERIAL PRIMARY KEY,
	name VARCHAR(255) COMMENT 'Название препарата',
	UNIQUE unique_name(name(10)), 
	description TEXT COMMENT 'Описание',
	instruction VARCHAR(255) COMMENT 'Инструкция препарата',
	recipe BIT(1),
	substance VARCHAR(255) COMMENT 'Составляющее вещество',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT = 'Препараты';

DROP TABLE IF EXISTS network_pharmacy;
CREATE TABLE network_pharmacy(
	id SERIAL,
	name VARCHAR(150)
) COMMENT = 'Сеть аптек' ; 

DROP TABLE IF EXISTS pharmacy;
CREATE TABLE pharmacy(
	id SERIAL,
	network_pharmacy_id BIGINT UNSIGNED NOT NULL,
	adress VARCHAR(255) COMMENT 'Адрес аптеки',
	PRIMARY KEY (id, network_pharmacy_id), -- чтобы не было 2 записей о аптеке и сети
    FOREIGN KEY (network_pharmacy_id) REFERENCES network_pharmacy(id)
) COMMENT = 'Аптека' ;

DROP TABLE IF EXISTS users;
CREATE TABLE users (
	id SERIAL PRIMARY KEY,
	name VARCHAR(255) COMMENT 'Имя покупателя',
	birthday_at DATE COMMENT 'Дата рождения',
	availability_discont BIT (1) DEFAULT 0 COMMENT 'Наличие скидки у покупателя',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT = 'Покупатели';

DROP TABLE IF EXISTS discounts_amount;
CREATE TABLE discounts_amount (
	id SERIAL PRIMARY KEY,
	type_discount VARCHAR(255) COMMENT 'Тип скидки',
	discount FLOAT UNSIGNED COMMENT 'Величина скидки от 0.0 до 1.0',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT = 'Скидки типы и размер';

-- В этой таблице скидки для отдельных категорий граждан, например инвалиды, пенсионеры и т.д.

DROP TABLE IF EXISTS discount_user;
CREATE TABLE discount_user (
	user_id BIGINT UNSIGNED,
	document_proof VARCHAR(255) COMMENT 'Документ подтвержающий скидку',
	discounts_amount_id BIGINT UNSIGNED NOT NULL,
	started_at DATETIME,
	finished_at DATETIME,
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (user_id) REFERENCES users (id),
	FOREIGN KEY (discounts_amount_id) REFERENCES discounts_amount (id)
) COMMENT = 'Скидки пользователей';
 
 DROP TABLE IF EXISTS availability_drug;
 CREATE TABLE availability_drug (
	id SERIAL PRIMARY KEY,
	pharmacy_id BIGINT UNSIGNED,
	drug_id BIGINT UNSIGNED,
	value INT UNSIGNED COMMENT 'Запас товарной позиции в аптеке',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (pharmacy_id) REFERENCES pharmacy(id),
	FOREIGN KEY (drug_id) REFERENCES drugs(id)
) COMMENT = 'Запас в аптеке';

DROP TABLE IF EXISTS price_drug;
CREATE TABLE price_drug (
	id SERIAL PRIMARY KEY,
	network_pharmacy_id BIGINT UNSIGNED,
	drug_id BIGINT UNSIGNED,
	price INT UNSIGNED COMMENT 'Цена препарата в сети аптек',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (network_pharmacy_id) REFERENCES network_pharmacy(id),
	FOREIGN KEY (drug_id) REFERENCES drugs(id)
) COMMENT = 'Цена в сети аптек';

DROP TABLE IF EXISTS analogues_group;
CREATE TABLE analogues_group(
	id SERIAL PRIMARY KEY,
	name VARCHAR(255) COMMENT 'Название группы'
) COMMENT = 'Список групп';

DROP TABLE IF EXISTS analogues_drug;
CREATE TABLE analogues_drug(
	drug_id BIGINT UNSIGNED NOT NULL,
	analogues_group_id BIGINT UNSIGNED NOT NULL,
    FOREIGN KEY (drug_id) REFERENCES drugs(id),
    FOREIGN KEY (analogues_group_id) REFERENCES analogues_group(id)
) COMMENT = 'Препараты, входящие в группу' ;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
	id SERIAL PRIMARY KEY,
	user_id BIGINT UNSIGNED,
	pharmacy_id BIGINT UNSIGNED,
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (user_id) REFERENCES users(id),
	FOREIGN KEY (pharmacy_id) REFERENCES pharmacy(id)
) COMMENT = 'Заказы';

DROP TABLE IF EXISTS orders_products;
CREATE TABLE orders_products (
	order_id BIGINT UNSIGNED,
	drug_id BIGINT UNSIGNED,
	total INT UNSIGNED DEFAULT 1 COMMENT 'Количество заказанных товарных позиций',
	created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
	updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (drug_id) REFERENCES drugs(id),
	FOREIGN KEY (order_id) REFERENCES orders(id)
) COMMENT = 'Состав заказа';
