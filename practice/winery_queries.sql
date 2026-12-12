-- название всех таблиц 
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- название таблиц и столбцов с типом данных
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;

--клиенты, купившие больше 3 бутылок за 2026 год, только доставленные заказы
--считаю количество заказов, бутылок и сумму по цене из позиции заказа
--сортировка по сумме по убыванию, при равенстве по id клиента

SELECT *
FROM clients;

SELECT *
FROM orders;

SELECT *
FROM order_items;

SELECT c.client_id, c.client_name,
    COUNT(DISTINCT o.order_id)  AS orders_amount,
    SUM(oi.quantity) AS botles_summery ,
    SUM(oi.quantity * oi.unit_price) AS rezult_sum
FROM clients AS c
LEFT JOIN orders AS o
    ON o.client_id = c.client_id
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'  AND EXTRACT(YEAR FROM o.order_date) = 2026 --SPLIT_PART(o.order_date::TEXT,'-', 1) = '2026'
GROUP BY c.client_id
HAVING SUM(oi.quantity) > 3
ORDER BY rezult_sum DESC, c.client_id;

--остатки, проданные бутылки и выручка по каждому товару, только доставленные заказы
--оставляю и товары без продаж, для них количество и выручка 0
--сортировка по выручке по убыванию, при равенстве по id товара

SELECT *
FROM finished_products;

SELECT fp.product_id, fp.name, fp.stock_quantity,
    SUM(
        CASE
            WHEN o.status = 'Delivered' THEN oi.quantity
            ELSE 0
        END
    )  AS summery_amount_of_botles,
    SUM(
        CASE
            WHEN o.status = 'Delivered' THEN oi.quantity * oi.unit_price
            ELSE 0
        END) AS earning
FROM finished_products AS fp
LEFT JOIN order_items AS oi
    ON oi.product_id = fp.product_id
LEFT JOIN orders AS o
    ON o.order_id = oi.order_id
GROUP BY fp.product_id
ORDER BY earning DESC, fp.product_id;


--товары дороже средней цены своего типа вина, учитываю и товары без остатка на складе
--вывожу среднюю цену и разницу с текущей, сортирую по разнице по убыванию, затем по id товара

WITH avg_gap AS (
    SELECT fp.product_id, fp.name, fp.wine_type, fp.price,
    AVG(fp.price) OVER(PARTITION BY fp.wine_type) AS avg_type_cost,
    (fp.price - AVG(fp.price) OVER(PARTITION BY fp.wine_type)) AS gap
    FROM finished_products AS fp
)

SELECT *
FROM avg_gap
WHERE gap > 0
ORDER BY gap DESC, product_id;


--дата предыдущего заказа клиента и сколько дней прошло между заказами, учитываю все статусы
--для первого заказа предыдущая дата и разница NULL
--заказы в один день упорядочиваю по id, результат по клиенту, дате и id заказа

SELECT o.order_id, o.client_id, c.client_name,
    o.order_date,
    LAG(o.order_date, 1, NULL) OVER(PARTITION BY o.client_id ORDER BY o.order_date, o.order_id) AS prev_order,
    o.order_date - (LAG(o.order_date, 1, NULL) OVER(PARTITION BY o.client_id ORDER BY o.order_date, o.order_id)) AS gap_days
FROM orders AS o
LEFT JOIN clients AS c --у заказа всегда есть клиент, но у клиента может не быть заказа 
    ON c.client_id = o.client_id
ORDER BY c.client_id, o.order_date, o.order_id