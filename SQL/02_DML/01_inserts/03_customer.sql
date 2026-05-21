-- =========================
-- CUSTOMERS COUNTRY
-- =========================

INSERT INTO customers.country (name)
VALUES
('Colombia'),
('Mexico'),
('Argentina'),
('Peru'),
('Chile');


-- =========================
-- CUSTOMERS DEPARTMENT
-- =========================

INSERT INTO customers.department
(country_id, name)
VALUES
(1, 'Huila'),
(1, 'Cundinamarca'),
(2, 'Jalisco'),
(3, 'Buenos Aires'),
(4, 'Lima');


-- =========================
-- CUSTOMERS CITY
-- =========================

INSERT INTO customers.city
(department_id, name)
VALUES
(1, 'Neiva'),
(2, 'Bogota'),
(3, 'Guadalajara'),
(4, 'La Plata'),
(5, 'Lima');


-- =========================
-- CUSTOMERS CUSTOMER
-- =========================

INSERT INTO customers.customer
(name, phone, email, address, city_id)
VALUES
('Carlos Ruiz', '3001111111', 'carlos@gmail.com', 'Street 1', 1),
('Maria Lopez', '3002222222', 'maria@gmail.com', 'Avenue 2', 2),
('Juan Perez', '3003333333', 'juan@gmail.com', 'Street 3', 3),
('Ana Torres', '3004444444', 'ana@gmail.com', 'Avenue 4', 4),
('Luis Gomez', '3005555555', 'luis@gmail.com', 'Street 5', 5);


-- =========================
-- CUSTOMERS CUSTOMER_TYPE
-- =========================

INSERT INTO customers.customer_type
(name, discount)
VALUES
('Gold', 20.00),
('Silver', 10.00),
('Bronze', 5.00),
('VIP', 25.00),
('Regular', 0.00);


-- =========================
-- CUSTOMERS CUSTOMER_CUSTOMER_TYPE
-- =========================

INSERT INTO customers.customer_customer_type
(customer_id, customer_type_id)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);


-- =========================
-- CUSTOMERS CUSTOMER_ADDRESS
-- =========================

INSERT INTO customers.customer_address
(customer_id, address, city_id)
VALUES
(1, 'Street 10 #5-20', 1),
(2, 'Avenue 15 #20-30', 2),
(3, 'Street 8 #12-45', 3),
(4, 'Street 25 #18-60', 4),
(5, 'Avenue 9 #30-12', 5);


-- =========================
-- CUSTOMERS CUSTOMER_HISTORY
-- =========================

INSERT INTO customers.customer_history
(customer_id, change_log)
VALUES
(1, 'Updated phone number'),
(2, 'Changed customer type'),
(3, 'Updated address'),
(4, 'Updated email'),
(5, 'Activated customer account');