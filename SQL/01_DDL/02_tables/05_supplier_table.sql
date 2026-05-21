CREATE TABLE suppliers.supplier (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),
    address TEXT
);

CREATE TABLE suppliers.product_supplier (
    id SERIAL PRIMARY KEY,
    product_id INT,
    supplier_id INT,

    CONSTRAINT fk_product_supplier_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id),

    CONSTRAINT fk_product_supplier_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);

CREATE TABLE suppliers.supplier_contact (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),

    CONSTRAINT fk_supplier_contact_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);

CREATE TABLE suppliers.supplier_contract (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    start_date DATE,
    end_date DATE,
    description TEXT,

    CONSTRAINT fk_supplier_contract_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);

CREATE TABLE suppliers.supplier_payment (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    amount NUMERIC(12,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_supplier_payment_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers.supplier(id)
);