BEGIN;

TRUNCATE TABLE
    order_items, orders, finished_products, barrels, wine_batches,
    harvests, clients, warehouses, production_methods,
    grape_varieties, vineyards
RESTART IDENTITY;

INSERT INTO vineyards (vineyard_id, name, location, area_hectares) VALUES
    (1, 'Nicosia', 'Sicily & Sardinia, Italy', 42.50),
    (2, 'Quinta dos Avidagos', 'Douro, Portugal', 65.00),
    (3, 'Rainstorm', 'Willamette Valley, Oregon, USA', 38.20),
    (4, 'St. Julian', 'Lake Michigan Shore, Michigan, USA', 51.00),
    (5, 'Sweet Cheeks', 'Willamette Valley, Oregon, USA', 27.40),
    (6, 'Tandem', 'Navarra, Spain', 33.60),
    (7, 'Terre di Giurfo', 'Vittoria, Sicily, Italy', 44.10),
    (8, 'Trimbach', 'Alsace, France', 72.00),
    (9, 'Heinz Eifel', 'Rheinhessen, Germany', 39.80),
    (10, 'Jean-Baptiste Adam', 'Alsace, France', 31.50),
    (11, 'Kirkland Signature', 'Napa Valley, California, USA', 80.00),
    (12, 'Leon Beyer', 'Alsace, France', 48.30),
    (13, 'Louis M. Martini', 'Alexander Valley, California, USA', 56.70),
    (14, 'Masseria Setteporte', 'Etna, Sicily, Italy', 29.90),
    (15, 'Chateau Ste. Michelle', 'Columbia Valley, Washington, USA', 95.00),
    (16, 'Beringer', 'Napa Valley, California, USA', 110.00),
    (17, 'Columbia Crest', 'Horse Heaven Hills, Washington, USA', 88.00),
    (18, 'Robert Mondavi', 'Napa Valley, California, USA', 120.00),
    (19, 'Sonoma-Cutrer', 'Sonoma Coast, California, USA', 60.00),
    (20, 'Domaine Zind-Humbrecht', 'Alsace, France', 41.00);

INSERT INTO grape_varieties (variety_id, name, color, sugar_content_percent) VALUES
    (1, 'White Blend', 'White', NULL),
    (2, 'Portuguese Red', 'Red', 22.00),
    (3, 'Pinot Gris', 'White', 19.50),
    (4, 'Riesling', 'White', 19.00),
    (5, 'Pinot Noir', 'Red', 21.00),
    (6, 'Tempranillo-Merlot', 'Red', 22.50),
    (7, 'Frappato', 'Red', 21.00),
    (8, 'Gewürztraminer', 'White', NULL),
    (9, 'Cabernet Sauvignon', 'Red', 23.00),
    (10, 'Nerello Mascalese', 'Red', 21.50),
    (11, 'Merlot', 'Red', 21.00),
    (12, 'Chardonnay', 'White', 20.50),
    (13, 'Sauvignon Blanc', 'White', 19.50),
    (14, 'Syrah', 'Red', 22.00),
    (15, 'Zinfandel', 'Red', 23.00),
    (16, 'Sangiovese', 'Red', 22.00),
    (17, 'Malbec', 'Red', 22.50),
    (18, 'Grenache', 'Red', 22.00),
    (19, 'Chenin Blanc', 'White', 20.00),
    (20, 'Viognier', 'White', NULL);
INSERT INTO production_methods (method_id, name, description, fermentation_temp_c, fermentation_duration_days) VALUES
    (1, 'Classic Dry', 'Метод сухого брожения', 18.00, 14),
    (2, 'Cool Fermentation', 'Низкотемпературное брожение', 15.00, 21),
    (3, 'Skin Contact', NULL, 22.00, 10),
    (4, 'Carbonic Maceration', 'Углекислотная мацерация', 28.00, 8),
    (5, 'Malolactic Fermentation', 'Яблочно-молочное брожение', 20.00, 30),
    (6, 'Oak Aging', 'Выдержка в дубе', 19.00, 180),
    (7, 'Stainless Steel', 'Ферментация в стальных ёмкостях', NULL, 16),
    (8, 'Late Harvest', 'Метод позднего сбора', 16.00, 25),
    (9, 'Sparkling Method', 'Вторичное брожение для игристого вина', 12.00, 60),
    (10, 'Rosé Short Maceration', 'Короткая мацерация для розе', 18.00, 5),
    (11, 'Whole Cluster', 'Ферментация целыми гроздями', 21.00, NULL),
    (12, 'Extended Maceration', 'Длительная мацерация', 24.00, 25),
    (13, 'Wild Yeast', 'Брожение на диких дрожжах', 18.00, 20),
    (14, 'Fortified Style', 'Креплёный стиль', 25.00, 18),
    (15, 'Sur Lie', 'Выдержка на осадке', 16.00, 90),
    (16, 'Amphora Aging', 'Выдержка в амфоре', 18.00, 120),
    (17, 'Partial Oak', 'Частичное использование дуба', 19.00, 75),
    (18, 'Blanc de Blancs', 'Игристый стиль из белого винограда', 11.00, 55),
    (19, 'Blanc de Noirs', 'Игристый стиль из красного винограда', 12.00, 55),
    (20, 'Reserve Blend', 'Купаж резервных вин', 18.00, 30);

INSERT INTO warehouses (warehouse_id, location, capacity_l) VALUES
    (1, 'Moscow, Warehouse 1', 120000.00),
    (2, 'Tallinn, Estonia', 95000.00),
    (3, 'Vilnius, Lithuania', 110000.00),
    (4, 'Berlin, Germany', 180000.00),
    (5, 'Paris, France', 160000.00),
    (6, 'Milan, Italy', 145000.00),
    (7, 'Madrid, Spain', 130000.00),
    (8, 'Lisbon, Portugal', 90000.00),
    (9, 'Vienna, Austria', 100000.00),
    (10, 'Prague, Czechia', 85000.00),
    (11, 'Warsaw, Poland', 125000.00),
    (12, 'Helsinki, Finland', 70000.00),
    (13, 'Stockholm, Sweden', 105000.00),
    (14, 'Copenhagen, Denmark', 80000.00),
    (15, 'Amsterdam, Netherlands', 115000.00),
    (16, 'Brussels, Belgium', 90000.00),
    (17, 'Zurich, Switzerland', 75000.00),
    (18, 'London, United Kingdom', 200000.00),
    (19, 'Dublin, Ireland', 65000.00),
    (20, 'Athens, Greece', 80000.00);

INSERT INTO clients (client_id, client_name, phone, email, address) VALUES
    (1, 'Baltic Wine House', '+37120000001', 'baltic.wine@gmail.com', 'Moscow, Lenina st. 1'),
    (2, 'North Cellar', '+37220000002', 'north.cellar@gmail.com', 'Tallinn, Estonia'),
    (3, 'Vilnius Tasting Room', '+37060000003', NULL, 'Moscow, Tverskaya st. 10'),
    (4, 'Berlin Bottle Shop', '+49300000004', NULL, 'Berlin, Germany'),
    (5, 'Maison du Vin', '+33100000005', 'client05@example.com', 'Paris, France'),
    (6, 'Enoteca Centrale', '+39020000006', 'enoteca.centrale@gmail.com', 'Milan, Italy'),
    (7, 'Bodega del Centro', '+34910000007', 'client07@example.com', 'Madrid, Spain'),
    (8, 'Lisboa Gourmet', '+35120000008', NULL, 'Lisbon, Portugal'),
    (9, 'Vienna Wine Club', '+43100000009', 'client09@example.com', 'Vienna, Austria'),
    (10, 'Prague Cellars', '+42020000010', 'client10@example.com', 'Prague, Czechia'),
    (11, 'Warsaw Wine Market', '+48220000011', 'client11@example.com', 'Warsaw, Poland'),
    (12, 'Helsinki Dining', '+35890000012', NULL, 'Helsinki, Finland'),
    (13, 'Stockholm Vintners', '+46800000013', 'client13@example.com', 'Stockholm, Sweden'),
    (14, 'Copenhagen Table', '+45300000014', 'client14@example.com', 'Copenhagen, Denmark'),
    (15, 'Amsterdam Wine Corner', '+31200000015', 'client15@example.com', 'Amsterdam, Netherlands'),
    (16, 'Brussels Bottle Store', '+32200000016', NULL, 'Brussels, Belgium'),
    (17, 'Zurich Wine Partners', '+41440000017', 'client17@example.com', 'Zurich, Switzerland'),
    (18, 'London Wine Merchants', '+44200000018', 'client18@example.com', 'London, United Kingdom'),
    (19, 'Dublin Cellar', '+35310000019', 'client19@example.com', 'Dublin, Ireland'),
    (20, 'Athens Wine Bar', '+30210000020', NULL, NULL);

INSERT INTO harvests (harvest_id, vineyard_id, variety_id, harvest_date, mass_kg) VALUES
    (1, 1, 1, '2023-08-01', 6500.00),
    (2, 2, 2, '2023-09-04', 7225.50),
    (3, 3, 3, '2023-08-07', 7951.00),
    (4, 4, 4, '2023-09-10', 8676.50),
    (5, 5, 5, '2023-08-13', 9402.00),
    (6, 6, 6, '2023-09-16', 10127.50),
    (7, 7, 7, '2023-08-19', 10853.00),
    (8, 8, 8, '2023-09-22', 11578.50),
    (9, 9, 9, '2023-08-25', 12304.00),
    (10, 10, 10, '2023-09-01', 13029.50),
    (11, 11, 11, '2023-08-04', 13755.00),
    (12, 12, 12, '2023-09-07', 14480.50),
    (13, 13, 13, '2023-08-10', 15206.00),
    (14, 14, 14, '2023-09-13', 15931.50),
    (15, 15, 15, '2023-08-16', 16657.00),
    (16, 16, 16, '2023-09-19', 17382.50),
    (17, 17, 17, '2023-08-22', 18108.00),
    (18, 18, 18, '2023-09-25', 18833.50),
    (19, 19, 19, '2023-08-01', 19559.00),
    (20, 20, 20, '2023-09-04', 20284.50);

INSERT INTO wine_batches (batch_id, harvest_id, method_id, production_start_date, volume_l, status, aging_months) VALUES
    (1, 1, 1, '2023-09-01', 3500.00, 'Aging', 3),
    (2, 2, 2, '2023-10-03', 4120.00, 'Ready', 6),
    (3, 3, 3, '2023-11-05', 4740.00, 'In Process', 9),
    (4, 4, 4, '2023-09-10', 5360.00, 'Bottling', NULL),
    (5, 5, 5, '2023-10-09', 5980.00, 'Quality Control', 18),
    (6, 6, 6, '2023-11-11', 6600.00, 'Aging', 24),
    (7, 7, 7, '2023-09-13', 7220.00, 'Ready', 3),
    (8, 8, 8, '2023-10-15', 7840.00, 'In Process', 6),
    (9, 9, 9, '2023-11-17', 8460.00, 'Bottling', 9),
    (10, 10, 10, '2023-09-19', 9080.00, 'Quality Control', NULL),
    (11, 11, 11, '2023-10-21', 9700.00, 'Aging', 18),
    (12, 12, 12, '2023-11-23', 10320.00, 'Ready', 24),
    (13, 13, 13, '2023-09-25', 10940.00, 'In Process', 3),
    (14, 14, 14, '2023-10-27', 11560.00, 'Bottling', 6),
    (15, 15, 15, '2023-11-02', 12180.00, 'Quality Control', 9),
    (16, 16, 16, '2023-09-19', 12800.00, 'Aging', NULL),
    (17, 17, 17, '2023-10-06', 13420.00, 'Ready', 18),
    (18, 18, 18, '2023-11-08', 14040.00, 'In Process', 24),
    (19, 19, 19, '2023-09-10', 14660.00, 'Bottling', 3),
    (20, 20, 20, '2023-10-12', 15280.00, 'Quality Control', 6);

INSERT INTO barrels (barrel_id, warehouse_id, batch_id, material, volume_l, filling_date) VALUES
    (1, 1, 1, 'French Oak', 225.00, '2023-10-01'),
    (2, 2, 2, 'American Oak', 350.00, '2023-11-03'),
    (3, 3, 3, 'Stainless Steel', 475.00, '2023-11-05'),
    (4, 4, 4, 'Acacia', 600.00, '2023-11-07'),
    (5, 5, NULL, 'Chestnut', 725.00, NULL),
    (6, 6, 6, 'French Oak', 225.00, '2023-11-11'),
    (7, 7, 7, 'American Oak', 350.00, '2023-10-13'),
    (8, 8, 8, 'Stainless Steel', 475.00, '2023-11-15'),
    (9, 9, 9, 'Acacia', 600.00, '2023-11-17'),
    (10, 10, 10, 'Chestnut', 725.00, '2023-11-19'),
    (11, 11, 11, 'French Oak', 225.00, '2023-10-21'),
    (12, 12, 12, 'American Oak', 350.00, NULL),
    (13, 13, 13, 'Stainless Steel', 475.00, '2023-10-25'),
    (14, 14, 14, 'Acacia', 600.00, '2023-11-27'),
    (15, 15, 15, 'Chestnut', 725.00, '2023-11-02'),
    (16, 16, 16, 'French Oak', 225.00, '2023-11-04'),
    (17, 17, 17, 'American Oak', 350.00, '2023-10-06'),
    (18, 18, 18, 'Stainless Steel', 475.00, '2023-11-08'),
    (19, 19, 19, 'Acacia', 600.00, '2023-10-10'),
    (20, 20, 20, 'Chestnut', 725.00, '2023-11-12');
INSERT INTO finished_products
(product_id, batch_id, warehouse_id, name, wine_type, bottling_year,
 bottle_volume_l, alcohol_percent, price, stock_quantity) VALUES
    (1, 1, 1, 'UCI Red Wine Sample 001', 'Red Dry', 2024, 0.75, 9.40, 8.99, 40),
    (2, 2, 1, 'UCI Red Wine Sample 002', 'Red Dry', 2024, 0.75, 9.80, 11.34, 57),
    (3, 3, 1, 'UCI Red Wine Sample 003', 'Red Dry', 2024, 0.75, 9.80, 13.69, 74),
    (4, 4, 2, 'UCI Red Wine Sample 004', 'Red Dry', 2024, 0.75, 9.80, 16.04, 91),
    (5, 5, 2, 'UCI Red Wine Sample 005', 'Red Dry', 2024, 0.75, 9.40, 18.39, 108),
    (6, 6, 4, 'UCI Red Wine Sample 006', 'Red Dry', 2024, 0.75, 9.40, 20.74, 125),
    (7, 7, 6, 'UCI Red Wine Sample 007', 'Red Dry', 2024, 0.75, 9.40, 23.09, 142),
    (8, 8, 8, 'UCI Red Wine Sample 008', 'Red Dry', 2024, 0.75, 10.00, 25.44, 159),
    (9, 9, 9, 'UCI Red Wine Sample 009', 'Red Dry', 2024, 0.75, 9.50, 27.79, 176),
    (10, 10, 10, 'UCI Red Wine Sample 010', 'Red Dry', 2024, 0.75, 10.50, 30.14, 193),
    (11, 11, 10, 'UCI Red Wine Sample 011', 'Red Dry', 2024, 0.75, 9.20, 32.49, 210),
    (12, 12, 12, 'UCI Red Wine Sample 012', 'Red Dry', 2024, 0.75, 10.50, 34.84, 227),
    (13, 13, 13, 'UCI Red Wine Sample 013', 'Red Dry', 2024, 0.75, 9.90, 37.19, 244),
    (14, 14, 14, 'UCI Red Wine Sample 014', 'Red Dry', 2024, 0.75, 9.10, 39.54, 261),
    (15, 15, 15, 'UCI Red Wine Sample 015', 'Red Dry', 2024, 0.75, 9.20, 41.89, 278),
    (16, 16, 15, 'UCI Red Wine Sample 016', 'Red Dry', 2024, 0.75, 9.20, 44.24, 295),
    (17, 17, 17, 'UCI Red Wine Sample 017', 'Red Dry', 2024, 0.75, 10.50, 46.59, 52),
    (18, 18, 18, 'UCI Red Wine Sample 018', 'Red Dry', 2024, 0.75, 9.30, 48.94, 69),
    (19, 19, 19, 'UCI Red Wine Sample 019', 'Red Dry', 2024, 0.75, 9.00, 51.29, 86),
    (20, 20, 20, 'UCI Red Wine Sample 020', 'Red Dry', 2024, 0.75, 9.20, 53.64, 103);

INSERT INTO orders (order_id, client_id, order_date, status, payment_method) VALUES
    (1, 1, '2024-03-01', 'Delivered', 'Card'),
    (2, 2, '2024-02-04', 'Processing', 'Bank Transfer'),
    (3, 3, '2024-03-07', 'Assembled', 'Cash'),
    (4, 4, '2024-04-10', 'Shipped', 'Online'),
    (5, 5, '2024-05-13', 'Cancelled', NULL),
    (6, 5, '2024-06-16', 'Delivered', 'Bank Transfer'),
    (7, 7, '2024-01-19', 'Processing', 'Cash'),
    (8, 7, '2024-02-22', 'Assembled', 'Online'),
    (9, 9, '2024-03-25', 'Shipped', 'Card'),
    (10, 10, '2024-04-01', 'Cancelled', 'Bank Transfer'),
    (11, 11, '2024-05-04', 'Delivered', 'Cash'),
    (12, 12, '2024-06-07', 'Processing', NULL),
    (13, 13, '2024-01-10', 'Assembled', 'Card'),
    (14, 14, '2024-02-13', 'Shipped', 'Bank Transfer'),
    (15, 15, '2024-03-16', 'Cancelled', 'Cash'),
    (16, 15, '2024-04-19', 'Delivered', 'Online'),
    (17, 17, '2024-05-22', 'Processing', 'Card'),
    (18, 18, '2024-06-25', 'Assembled', 'Bank Transfer'),
    (19, 19, '2024-01-01', 'Shipped', 'Cash'),
    (20, 20, '2024-02-04', 'Cancelled', 'Online');


INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 1, 10.99),
    (2, 2, 2, 2, 15.24),
    (3, 3, 3, 3, 19.49),
    (4, 4, 4, 4, 23.74),
    (5, 5, 5, 5, 27.99),
    (6, 6, 6, 6, 32.24),
    (7, 7, 7, 7, 36.49),
    (8, 8, 8, 8, 40.74),
    (9, 9, 9, 9, 44.99),
    (10, 10, 10, 10, 49.24),
    (11, 11, 11, 11, 53.49),
    (12, 12, 12, 12, 57.74),
    (13, 13, 13, 1, 61.99),
    (14, 14, 14, 2, 66.24),
    (15, 15, 15, 3, 70.49),
    (16, 16, 16, 4, 74.74),
    (17, 17, 17, 5, 78.99),
    (18, 18, 18, 6, 83.24),
    (19, 19, 19, 7, 87.49),
    (20, 20, 20, 8, 91.74);

SELECT setval(pg_get_serial_sequence('vineyards', 'vineyard_id'), (SELECT MAX(vineyard_id) FROM vineyards), true);
SELECT setval(pg_get_serial_sequence('grape_varieties', 'variety_id'), (SELECT MAX(variety_id) FROM grape_varieties), true);
SELECT setval(pg_get_serial_sequence('production_methods', 'method_id'), (SELECT MAX(method_id) FROM production_methods), true);
SELECT setval(pg_get_serial_sequence('warehouses', 'warehouse_id'), (SELECT MAX(warehouse_id) FROM warehouses), true);
SELECT setval(pg_get_serial_sequence('clients', 'client_id'), (SELECT MAX(client_id) FROM clients), true);
SELECT setval(pg_get_serial_sequence('harvests', 'harvest_id'), (SELECT MAX(harvest_id) FROM harvests), true);
SELECT setval(pg_get_serial_sequence('wine_batches', 'batch_id'), (SELECT MAX(batch_id) FROM wine_batches), true);
SELECT setval(pg_get_serial_sequence('barrels', 'barrel_id'), (SELECT MAX(barrel_id) FROM barrels), true);
SELECT setval(pg_get_serial_sequence('finished_products', 'product_id'), (SELECT MAX(product_id) FROM finished_products), true);
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), (SELECT MAX(order_id) FROM orders), true);
SELECT setval(pg_get_serial_sequence('order_items', 'item_id'), (SELECT MAX(item_id) FROM order_items), true);

COMMIT;
