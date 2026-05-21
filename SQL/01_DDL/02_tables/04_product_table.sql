CREATE TABLE products.category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE products.subcategory (
    id SERIAL PRIMARY KEY,
    category_id INT,
    name VARCHAR(100),
    description TEXT,

    CONSTRAINT fk_subcategory_category
        FOREIGN KEY (category_id)
        REFERENCES products.category(id)
);

CREATE TABLE products.brand (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE products.product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12,2),
    stock INT DEFAULT 0,
    brand_id INT,
    subcategory_id INT,
    status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_product_brand
        FOREIGN KEY (brand_id)
        REFERENCES products.brand(id),

    CONSTRAINT fk_product_subcategory
        FOREIGN KEY (subcategory_id)
        REFERENCES products.subcategory(id)
);

CREATE TABLE products.product_image (
    id SERIAL PRIMARY KEY,
    product_id INT,
    url TEXT,

    CONSTRAINT fk_product_image_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE products.product_attribute (
    id SERIAL PRIMARY KEY,
    product_id INT,
    name VARCHAR(100),
    value VARCHAR(255),

    CONSTRAINT fk_product_attribute_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE products.price_history (
    id SERIAL PRIMARY KEY,
    product_id INT,
    old_price NUMERIC(12,2),
    new_price NUMERIC(12,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_price_history_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE products.barcode (
    id SERIAL PRIMARY KEY,
    product_id INT,
    code VARCHAR(100) UNIQUE,

    CONSTRAINT fk_barcode_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE products.product_tag (
    id SERIAL PRIMARY KEY,
    product_id INT,
    tag VARCHAR(100),

    CONSTRAINT fk_product_tag_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE products.supplier (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),
    address TEXT
);

CREATE TABLE products.product_supplier (
    id SERIAL PRIMARY KEY,
    product_id INT,
    supplier_id INT,

    CONSTRAINT fk_product_supplier_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id),

    CONSTRAINT fk_product_supplier_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES products.supplier(id)
);

CREATE TABLE products.supplier_contact (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),

    CONSTRAINT fk_supplier_contact_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES products.supplier(id)
);

CREATE TABLE products.supplier_contract (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    start_date DATE,
    end_date DATE,
    description TEXT,

    CONSTRAINT fk_supplier_contract_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES products.supplier(id)
);

CREATE TABLE products.supplier_payment (
    id SERIAL PRIMARY KEY,
    supplier_id INT,
    amount NUMERIC(12,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_supplier_payment_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES products.supplier(id)
);