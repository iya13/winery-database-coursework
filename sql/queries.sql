SELECT * FROM vineyards;

SELECT * FROM grape_varieties;

SELECT * FROM harvests;

SELECT * FROM production_methods;

SELECT * FROM wine_batches;

SELECT * FROM warehouses;

SELECT * FROM barrels;

SELECT * FROM finished_products;

SELECT * FROM clients;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT AVG(v.area_hectares) AS avg_hectares
FROM vineyards AS v;

SELECT MAX(g.sugar_content_percent)
FROM grape_varieties AS g;

--виноградники с которых урожай больше был, чем средний показатель урожая в целом
SELECT h.vineyard_id, v.name, h.harvest_id, h.harvest_date
FROM harvests AS h
JOIN vineyards AS v
    ON v.vineyard_id = h.vineyard_id
WHERE h.mass_kg > (SELECT AVG(mass_kg) FROM harvests);

--масса собранная с каждого вингорадника по возр
SELECT v.name, v.vineyard_id, SUM(mass_kg) AS total_mass
FROM harvests AS h
JOIN vineyards AS v
    ON v.vineyard_id = h.vineyard_id
GROUP BY v.vineyard_id
ORDER BY total_mass ASC;

--какие вина с разливом 24 25ого года храняться на каком складе
SELECT w.warehouse_id, w.location, STRING_AGG(fp.name, ', ') AS wines
FROM warehouses AS w
JOIN finished_products AS fp
    ON fp.warehouse_id = w.warehouse_id
WHERE fp.bottling_year IN (2024, 2025)
GROUP BY w.warehouse_id;

--сумма всех заказов каждого клиента
SELECT c.client_id, c.client_name, SUM(oi.unit_price * oi.quantity) AS sumi
FROM clients AS c
JOIN orders AS o 
    ON o.client_id = c.client_id
JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY c.client_id
ORDER BY sumi DESC;

--клиенты с московскими адресами
SELECT c.client_id, c.client_name, c.address
FROM clients AS c
WHERE c.address LIKE 'Moscow%';

--склады, на которых суммарно хранится не более 500 бутылок вина + его местоположение, 
--количество различных наименований вин и общее количество бутылок, учитывать в том числе склады, на которых готовой продукции нет

SELECT w.warehouse_id, w.location, COUNT(DISTINCT fp.name) AS wine_types, COALESCE(SUM(fp.stock_quantity), 0) AS total_bottles
FROM warehouses AS w
LEFT JOIN finished_products AS fp
    ON fp.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id
HAVING COALESCE(SUM(fp.stock_quantity), 0) <= 500
ORDER BY total_bottles DESC;

--
SELECT order_id, client_id, order_date, status
FROM orders
WHERE order_date BETWEEN '2026-03-01' AND '2026-03-31'
ORDER BY order_date;

SELECT client_id, client_name, email,
    CASE
        WHEN email IS NULL THEN 'Не указана'
        ELSE 'Указана'
    END AS email_status
FROM clients;

--клиенты без заказов
SELECT c.client_id, c.client_name--, o.order_id
FROM clients AS c
LEFT JOIN orders AS o
    ON c.client_id = o.client_id
WHERE o.order_id IS NULL
ORDER BY c.client_id;