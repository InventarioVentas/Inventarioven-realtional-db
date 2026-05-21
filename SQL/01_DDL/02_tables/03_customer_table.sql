CREATE TABLE customers.country (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE customers.department (
    id SERIAL PRIMARY KEY,
    country_id INT,
    name VARCHAR(100),

    CONSTRAINT fk_department_country
        FOREIGN KEY (country_id)
        REFERENCES customers.country(id)
);

CREATE TABLE customers.city (
    id SERIAL PRIMARY KEY,
    department_id INT,
    name VARCHAR(100),

    CONSTRAINT fk_city_department
        FOREIGN KEY (department_id)
        REFERENCES customers.department(id)
);

CREATE TABLE customers.customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(150),
    address TEXT,
    city_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_customer_city
        FOREIGN KEY (city_id)
        REFERENCES customers.city(id)
);

CREATE TABLE customers.customer_type (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    discount NUMERIC(5,2)
);

CREATE TABLE customers.customer_customer_type (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    customer_type_id INT,

    CONSTRAINT fk_customer_customer_type_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers.customer(id),

    CONSTRAINT fk_customer_customer_type_type
        FOREIGN KEY (customer_type_id)
        REFERENCES customers.customer_type(id)
);

CREATE TABLE customers.customer_address (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    address TEXT,
    city_id INT,

    CONSTRAINT fk_customer_address_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers.customer(id),

    CONSTRAINT fk_customer_address_city
        FOREIGN KEY (city_id)
        REFERENCES customers.city(id)
);

CREATE TABLE customers.customer_history (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    change_log TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_customer_history_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers.customer(id)
);