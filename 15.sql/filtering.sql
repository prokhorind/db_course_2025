-- SQL: WHERE, DISTINCT, AND / OR / NOT, LIKE, IN, BETWEEN
-- Демонстраційні приклади для вчителя
-- PostgreSQL / Beekeeper Studio
--
-- Спочатку створіть таблицю та наповніть її даними.
-- Цей файл містить приклади для пояснення теми та демонстрації.

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    stock INTEGER,
    brand VARCHAR(50)
);

INSERT INTO products (name, category, price, stock, brand)
VALUES
('Laptop Pro 15', 'Laptop', 45000, 5, 'Apple'),
('Laptop Air 13', 'Laptop', 38000, 8, 'Apple'),
('ThinkPad T14', 'Laptop', 42000, 4, 'Lenovo'),
('IdeaPad 3', 'Laptop', 25000, 10, 'Lenovo'),
('Galaxy S24', 'Smartphone', 32000, 12, 'Samsung'),
('Galaxy A55', 'Smartphone', 18000, 15, 'Samsung'),
('iPhone 15', 'Smartphone', 41000, 6, 'Apple'),
('Redmi Note 13', 'Smartphone', 9000, 20, 'Xiaomi'),
('AirPods Pro', 'Accessories', 11000, 7, 'Apple'),
('Galaxy Buds', 'Accessories', 6000, 9, 'Samsung'),
('Logitech MX Master', 'Accessories', 4500, 14, 'Logitech'),
('Mechanical Keyboard', 'Accessories', 3500, 11, 'Logitech'),
('Dell Monitor 27', 'Monitor', 14000, 3, 'Dell'),
('LG Monitor 24', 'Monitor', 8500, 8, 'LG'),
('Samsung Monitor 32', 'Monitor', 22000, 2, 'Samsung');

-- Перегляд усіх записів
SELECT * FROM products;


-- 1. WHERE: оператори порівняння
-- Товари, ціна яких більша за 20000
SELECT *
FROM products
WHERE price > 20000;

-- Товари дешевші за 10000
SELECT *
FROM products
WHERE price < 10000;

-- Товари з кількістю на складі рівно 5
SELECT *
FROM products
WHERE stock = 5;

-- Товари, що не належать до категорії Laptop
SELECT *
FROM products
WHERE category <> 'Laptop';


-- 2. DISTINCT: унікальні значення
-- Унікальні категорії
SELECT DISTINCT category
FROM products;

-- Унікальні бренди
SELECT DISTINCT brand
FROM products;

-- Унікальні комбінації категорії та бренду
SELECT DISTINCT category, brand
FROM products;


-- 3. AND: усі умови мають виконуватися
-- Ноутбуки дорожчі за 30000, яких на складі більше 5
SELECT *
FROM products
WHERE category = 'Laptop'
AND price > 30000
AND stock > 5;


-- 4. OR: достатньо виконання однієї умови
-- Товари Apple або Samsung
SELECT *
FROM products
WHERE brand = 'Apple'
OR brand = 'Samsung';


-- AND та OR разом: використання дужок
-- Смартфони Apple або Samsung, дорожчі за 15000
SELECT *
FROM products
WHERE (brand = 'Apple' OR brand = 'Samsung')
AND category = 'Smartphone'
AND price > 15000;

-- Пріоритет AND над OR: приклад для обговорення
SELECT *
FROM products
WHERE brand = 'Apple'
OR (brand = 'Samsung' AND price > 20000);


-- 5. NOT: заперечення
-- Усі товари, крім Apple
SELECT *
FROM products
WHERE NOT brand = 'Apple';

-- Альтернативний запис
SELECT *
FROM products
WHERE brand <> 'Apple';

-- Товари, які не належать до Accessories
SELECT *
FROM products
WHERE NOT category = 'Accessories';


-- 6. LIKE: пошук за шаблоном
-- Назви, які починаються з Galaxy
SELECT *
FROM products
WHERE name LIKE 'Galaxy%';

-- Назви, які закінчуються на 13
SELECT *
FROM products
WHERE name LIKE '%13';

-- Назви, які містять Monitor
SELECT *
FROM products
WHERE name LIKE '%Monitor%';

-- Назви, у яких другий символ i
SELECT *
FROM products
WHERE name LIKE '_i%';

-- ILIKE у PostgreSQL: пошук без врахування регістру
SELECT *
FROM products
WHERE name ILIKE '%monitor%';


-- 7. IN: перевірка значення за списком
-- Товари брендів Apple, Samsung або Xiaomi
SELECT *
FROM products
WHERE brand IN ('Apple', 'Samsung', 'Xiaomi');

-- Ноутбуки та монітори
SELECT *
FROM products
WHERE category IN ('Laptop', 'Monitor');

-- NOT IN: виключення кількох значень
SELECT *
FROM products
WHERE brand NOT IN ('Apple', 'Samsung');


-- 8. BETWEEN: діапазон значень (межі включені)
-- Товари в діапазоні цін від 10000 до 30000
SELECT *
FROM products
WHERE price BETWEEN 10000 AND 30000;

-- Товари, яких на складі від 5 до 10 включно
SELECT *
FROM products
WHERE stock BETWEEN 5 AND 10;

-- NOT BETWEEN: за межами діапазону
SELECT *
FROM products
WHERE price NOT BETWEEN 10000 AND 30000;
