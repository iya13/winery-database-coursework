-- 1. Виноградники
CREATE TABLE vineyards (
    vineyard_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    area_hectares DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_vineyards_area CHECK (area_hectares > 0)
);

-- 2. Сорта винограда
CREATE TABLE grape_varieties (
    variety_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    color VARCHAR(30) NOT NULL,
    sugar_content_percent DECIMAL(5,2)
);

-- 3. Урожай
CREATE TABLE harvests (
    harvest_id SERIAL PRIMARY KEY,
    vineyard_id INTEGER NOT NULL,
    variety_id INTEGER NOT NULL,
    harvest_date DATE NOT NULL,
    mass_kg DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_harvests_vineyard
        FOREIGN KEY (vineyard_id) REFERENCES vineyards (vineyard_id),
    CONSTRAINT fk_harvests_variety
        FOREIGN KEY (variety_id) REFERENCES grape_varieties (variety_id),
    CONSTRAINT chk_harvests_mass CHECK (mass_kg > 0)
);

-- 4. Способ приготовления
CREATE TABLE production_methods (
    method_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    fermentation_temp_c DECIMAL(5,2),
    fermentation_duration_days INTEGER
);

-- 5. Партия вина
CREATE TABLE wine_batches (
    batch_id SERIAL PRIMARY KEY,
    harvest_id INTEGER NOT NULL,
    method_id INTEGER NOT NULL,
    production_start_date DATE NOT NULL,
    volume_l DECIMAL(12,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    aging_months INTEGER,
    CONSTRAINT fk_batches_harvest
        FOREIGN KEY (harvest_id) REFERENCES harvests (harvest_id),
    CONSTRAINT fk_batches_method
        FOREIGN KEY (method_id) REFERENCES production_methods (method_id),
    CONSTRAINT chk_batches_volume CHECK (volume_l > 0)
);

-- 6. Склады
CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location VARCHAR(255) NOT NULL,
    capacity_l DECIMAL(12,2) NOT NULL,
    CONSTRAINT chk_warehouses_capacity CHECK (capacity_l > 0)
);

-- 7. Бочки
CREATE TABLE barrels (
    barrel_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER NOT NULL,
    batch_id INTEGER,
    material VARCHAR(50) NOT NULL,
    volume_l DECIMAL(10,2) NOT NULL,
    filling_date DATE,
    CONSTRAINT fk_barrels_warehouse
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT fk_barrels_batch
        FOREIGN KEY (batch_id) REFERENCES wine_batches (batch_id),
    CONSTRAINT chk_barrels_volume CHECK (volume_l > 0)
);

-- 8. Готовая продукция
CREATE TABLE finished_products (
    product_id SERIAL PRIMARY KEY,
    batch_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    wine_type VARCHAR(50) NOT NULL,
    bottling_year INTEGER NOT NULL,
    bottle_volume_l DECIMAL(4,2) NOT NULL,
    alcohol_percent DECIMAL(4,2) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT fk_products_batch
        FOREIGN KEY (batch_id) REFERENCES wine_batches (batch_id),
    CONSTRAINT fk_products_warehouse
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT chk_products_price CHECK (price >= 0),
    CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0)
);

-- 9. Клиент
CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    email VARCHAR(255),
    address VARCHAR(255)
);

-- 10. Заказ
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL,
    payment_method VARCHAR(50),
    CONSTRAINT fk_orders_client
        FOREIGN KEY (client_id) REFERENCES clients (client_id)
);

-- 11. Позиция заказа
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES finished_products (product_id),
    CONSTRAINT chk_order_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_items_price CHECK (unit_price >= 0)
);


