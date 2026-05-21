CREATE TABLE sales.sale (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(12,2),

    CONSTRAINT fk_sale_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers.customer(id),

    CONSTRAINT fk_sale_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE sales.sale_detail (
    id SERIAL PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,
    price NUMERIC(12,2),

    CONSTRAINT fk_sale_detail_sale
        FOREIGN KEY (sale_id)
        REFERENCES sales.sale(id),

    CONSTRAINT fk_sale_detail_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);

CREATE TABLE sales.invoice (
    id SERIAL PRIMARY KEY,
    sale_id INT,
    invoice_number VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_invoice_sale
        FOREIGN KEY (sale_id)
        REFERENCES sales.sale(id)
);

CREATE TABLE sales.payment_method (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE sales.payment (
    id SERIAL PRIMARY KEY,
    sale_id INT,
    payment_method_id INT,
    amount NUMERIC(12,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_sale
        FOREIGN KEY (sale_id)
        REFERENCES sales.sale(id),

    CONSTRAINT fk_payment_payment_method
        FOREIGN KEY (payment_method_id)
        REFERENCES sales.payment_method(id)
);

CREATE TABLE sales.sale_return (
    id SERIAL PRIMARY KEY,
    sale_id INT,
    reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_sale_return_sale
        FOREIGN KEY (sale_id)
        REFERENCES sales.sale(id)
);

CREATE TABLE sales.cart (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_cart_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers.customer(id)
);

CREATE TABLE sales.cart_item (
    id SERIAL PRIMARY KEY,
    cart_id INT,
    product_id INT,
    quantity INT,

    CONSTRAINT fk_cart_item_cart
        FOREIGN KEY (cart_id)
        REFERENCES sales.cart(id),

    CONSTRAINT fk_cart_item_product
        FOREIGN KEY (product_id)
        REFERENCES products.product(id)
);