CREATE TABLE inventory.warehouse (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    location TEXT
);

CREATE TABLE inventory.inventory (
    id SERIAL PRIMARY KEY,
    product_id INT,
    warehouse_id INT,
    quantity INT DEFAULT 0,

    CONSTRAINT fk_inventory_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id),

    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY (warehouse_id)
        REFERENCES inventory.warehouse(id)
);

CREATE TABLE inventory.inventory_movement (
    id SERIAL PRIMARY KEY,
    product_id INT,
    type VARCHAR(50),
    quantity INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_movement_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE inventory.batch (
    id SERIAL PRIMARY KEY,
    product_id INT,
    batch_number VARCHAR(100),
    expiration_date DATE,

    CONSTRAINT fk_batch_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE inventory.inventory_adjustment (
    id SERIAL PRIMARY KEY,
    product_id INT,
    reason TEXT,
    quantity INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_adjustment_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE inventory.transfer (
    id SERIAL PRIMARY KEY,
    origin_id INT,
    destination_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transfer_origin
        FOREIGN KEY (origin_id)
        REFERENCES inventory.warehouse(id),

    CONSTRAINT fk_transfer_destination
        FOREIGN KEY (destination_id)
        REFERENCES inventory.warehouse(id)
);