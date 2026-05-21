CREATE TABLE purchases.purchase (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(12,2),

    CONSTRAINT fk_purchase_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);

CREATE TABLE purchases.purchase_detail (
    id SERIAL PRIMARY KEY,
    purchase_id INT,
    product_id INT,
    quantity INT,
    price NUMERIC(12,2),

    CONSTRAINT fk_purchase_detail_purchase
        FOREIGN KEY (purchase_id)
        REFERENCES purchases.purchase(id),

    CONSTRAINT fk_purchase_detail_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE purchases.purchase_order (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_purchase_order_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);

CREATE TABLE purchases.purchase_receipt (
    id SERIAL PRIMARY KEY,
    purchase_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_purchase_receipt_purchase
        FOREIGN KEY (purchase_id)
        REFERENCES purchases.purchase(id)
);

CREATE TABLE purchases.purchase_return (
    id SERIAL PRIMARY KEY,
    purchase_id INT,
    reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_purchase_return_purchase
        FOREIGN KEY (purchase_id)
        REFERENCES purchases.purchase(id)
);