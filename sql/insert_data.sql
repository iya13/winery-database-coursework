TRUNCATE TABLE
    order_items,
    orders,
    finished_products,
    barrels,
    wine_batches,
    harvests,
    clients,
    warehouses,
    production_methods,
    grape_varieties,
    vineyards
RESTART IDENTITY;

-- 1. Виноградники (4 записи)
INSERT INTO vineyards (name, location, area_hectares) VALUES
('Sun Valley', 'Crimea, Sudak', 150.50),
('Massandra', 'Crimea, Yalta', 300.00),
('Abrau-Durso', 'Krasnodar, Novorossiysk', 250.75),
('Lefkadia', 'Krasnodar, Krymsk', 100.00);

-- 2. Сорта винограда (4 записи)
INSERT INTO grape_varieties (name, color, sugar_content_percent) VALUES
('Cabernet Sauvignon', 'Red', 22.50),
('Merlot', 'Red', 21.00),
('Chardonnay', 'White', 20.50),
('Riesling', 'White', 19.00);

-- 3. Способы приготовления (4 записи)
INSERT INTO production_methods (name, description, fermentation_temp_c, fermentation_duration_days) VALUES
('Classic Dry', 'Fermentation without added sugar', 18.00, 14),
('Semi-Sweet', 'Stopping fermentation with residual sugar', 20.00, 12),
('Fortified', 'Heat treatment and alcohol addition', 25.00, 20),
('Sparkling', 'Secondary fermentation in the bottle', 12.00, 60);

-- 4. Склады (4 записи)
INSERT INTO warehouses (location, capacity_l) VALUES
('Moscow, Warehouse 1', 100000.00),
('St. Petersburg, Warehouse 2', 50000.00),
('Krasnodar, Warehouse 3', 200000.00),
('Novosibirsk, Warehouse 4', 30000.00);

-- 5. Клиенты (4 записи)
INSERT INTO clients (client_name, phone, email, address) VALUES
('Ivan Ivanov', '+79101112233', 'ivanov@mail.ru', 'Moscow, Lenina st. 1'),
('Wine World LLC', '+74951112233', 'info@wineworld.ru', 'Moscow, Tverskaya st. 10'),
('Maria Petrova', '+79202223344', 'petrova@gmail.com', 'St. Petersburg, Nevsky pr. 5'),
('Gourmet Restaurant', '+78123334455', 'order@gurman.ru', 'St. Petersburg, Rubinshteina st. 15');

-- 6. Урожай (5 записей)
INSERT INTO harvests (vineyard_id, variety_id, harvest_date, mass_kg) VALUES
(1, 1, '2023-09-15', 15000.50),
(2, 2, '2023-09-20', 20000.00),
(3, 3, '2023-08-25', 12000.75),
(4, 4, '2023-09-10', 8000.00),
(1, 2, '2023-09-18', 10500.00);

-- 7. Партии вина (5 записей)
INSERT INTO wine_batches (harvest_id, method_id, production_start_date, volume_l, status, aging_months) VALUES
(1, 1, '2023-10-01', 10000.00, 'Aging', 12),
(2, 2, '2023-10-05', 15000.00, 'Ready', 6),
(3, 1, '2023-09-01', 8000.00, 'Ready', 3),
(4, 3, '2023-10-10', 5000.00, 'Aging', 24),
(5, 4, '2023-10-15', 20000.00, 'In Process', 9);

-- 8. Бочки (5 записей)
INSERT INTO barrels (warehouse_id, batch_id, material, volume_l, filling_date) VALUES
(1, 1, 'French Oak', 225.00, '2023-10-02'),
(1, 2, 'French Oak', 225.00, '2023-10-06'),
(2, 3, 'Steel', 1000.00, '2023-09-02'),
(3, 4, 'Caucasian Oak', 500.00, '2023-10-11'),
(4, 5, 'Steel', 2000.00, '2023-10-16');

-- 9. Готовая продукция (5 записей)
INSERT INTO finished_products (batch_id, warehouse_id, name, wine_type, bottling_year, bottle_volume_l, alcohol_percent, price, stock_quantity) VALUES
(1, 1, 'Cabernet Sun Valley', 'Red Dry', 2024, 0.75, 13.50, 1500.00, 500),
(2, 1, 'Merlot Massandra', 'Red Semi-Sweet', 2024, 0.75, 12.00, 1200.00, 300),
(3, 2, 'Chardonnay Abrau', 'White Dry', 2023, 0.75, 12.50, 1100.00, 450),
(4, 3, 'Riesling Lefkadia', 'White Dry', 2025, 0.75, 11.00, 2500.00, 100),
(5, 3, 'Sparkling Crimean', 'Sparkling', 2024, 0.75, 12.00, 1800.00, 200);

-- 10. Заказ (4 записи)
INSERT INTO orders (client_id, order_date, status, payment_method) VALUES
(1, '2026-03-01', 'Delivered', 'Card'),
(2, '2026-03-02', 'Processing', 'Bank Transfer'),
(3, '2026-03-05', 'Delivered', 'Cash'),
(4, '2026-03-06', 'Assembled', 'Bank Transfer');

-- 11. Позиция заказа (6 записей)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 1500.00),
(2, 3, 10, 1100.00),
(3, 2, 1, 1200.00),
(4, 5, 24, 1800.00),
(1, 4, 1, 2500.00),
(2, 1, 5, 1500.00);


----НОВОЕ ДЛЯ ПРОВЕРКИ С НУЛЛ

-- 1. Клиенты
INSERT INTO clients (client_name, phone, email, address) VALUES
('Anna Sokolova', '+79161110001', NULL, NULL),
('Pavel Smirnov', '+79161110002', 'pavel@gmail.com', NULL),
('Wine Club North', '+74951110003', 'orders@northwine.ru', NULL),
('Elena Volkova', '+79161110004', NULL, 'Moscow, Lesnaya st. 12'),
('Cafe Riverside', '+74951110005', 'hello@riverside.ru', 'Moscow, Sadovaya st. 8'),
('Sergey Antonov', '+79161110006', 'sergey@yahoo.com', NULL);


-- 2. Склады
INSERT INTO warehouses (location, capacity_l) VALUES
('Kazan, Reserve Warehouse', 35000.00),
('Moscow, Empty Warehouse', 28000.00);


-- 3. Бочки
INSERT INTO barrels (warehouse_id, batch_id, material, volume_l, filling_date) VALUES
(1, NULL, 'American Oak', 225.00, NULL),
(2, NULL, 'French Oak', 300.00, NULL),
(3, NULL, 'Steel', 1500.00, NULL);


-- 4. Сорта винограда
INSERT INTO grape_varieties (name, color, sugar_content_percent) VALUES
('Pinot Noir', 'Red', NULL),
('Sauvignon Blanc', 'White', 19.25),
('Muscat', 'White', NULL);


-- 5. Способы приготовления
INSERT INTO production_methods (name, description, fermentation_temp_c, fermentation_duration_days) VALUES
('Natural Fermentation', NULL, NULL, NULL),
('Cold Fermentation', 'Low-temperature fermentation', 14.00, NULL);


-- 6. Виноградники
INSERT INTO vineyards (name, location, area_hectares) VALUES
('North Ridge', 'Rostov, Don Valley', 85.00);


-- 7. Готовая продукция
INSERT INTO finished_products (
    batch_id, warehouse_id, name, wine_type,
    bottling_year, bottle_volume_l, alcohol_percent,
    price, stock_quantity
) VALUES
(2, 3, 'Merlot Massandra Mini', 'Red Semi-Sweet', 2025, 0.38, 12.00, 650.00, 0),
(3, 3, 'Chardonnay Abrau Reserve', 'White Dry', 2024, 0.75, 12.50, 1600.00, 100);


-- 8. Заказы
INSERT INTO orders (order_id, client_id, order_date, status, payment_method) VALUES
(5, 1, '2026-05-12', 'Processing', NULL),
(6, 2, '2026-08-20', 'Delivered', 'Card');


-- 9. Позиции заказов
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(5, 1, 2, 1500.00),
(6, 2, 4, 1200.00);

SELECT setval(pg_get_serial_sequence('orders', 'order_id'), (SELECT MAX(order_id) FROM orders), true);
