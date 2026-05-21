-- =========================
-- SUPPLIERS SUPPLIER
-- =========================

INSERT INTO suppliers.supplier
(name, phone, email, address)
VALUES
('Tech Supplies', '3001111111', 'tech@gmail.com', 'Street 10'),
('Global Electronics', '3002222222', 'global@gmail.com', 'Avenue 20'),
('Nike Distribution', '3003333333', 'nike@gmail.com', 'Street 30'),
('HP Business', '3004444444', 'hp@gmail.com', 'Avenue 40'),
('Fitness World', '3005555555', 'fitness@gmail.com', 'Street 50');


-- =========================
-- SUPPLIERS PRODUCT_SUPPLIER
-- =========================

INSERT INTO suppliers.product_supplier
(product_id, supplier_id)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);


-- =========================
-- SUPPLIERS SUPPLIER_CONTACT
-- =========================

INSERT INTO suppliers.supplier_contact
(supplier_id, name, phone, email)
VALUES
(1, 'Carlos Diaz', '3101111111', 'carlos@tech.com'),
(2, 'Maria Lopez', '3102222222', 'maria@global.com'),
(3, 'Juan Perez', '3103333333', 'juan@nike.com'),
(4, 'Ana Torres', '3104444444', 'ana@hp.com'),
(5, 'Luis Gomez', '3105555555', 'luis@fitness.com');


-- =========================
-- SUPPLIERS SUPPLIER_CONTRACT
-- =========================

INSERT INTO suppliers.supplier_contract
(supplier_id, start_date, end_date, description)
VALUES
(1, '2026-01-01', '2026-12-31', 'Technology supply contract'),
(2, '2026-02-01', '2026-11-30', 'Electronics distribution agreement'),
(3, '2026-03-01', '2026-10-31', 'Sports products contract'),
(4, '2026-04-01', '2026-09-30', 'Computer equipment agreement'),
(5, '2026-05-01', '2026-08-31', 'Fitness equipment contract');


-- =========================
-- SUPPLIERS SUPPLIER_PAYMENT
-- =========================

INSERT INTO suppliers.supplier_payment
(supplier_id, amount)
VALUES
(1, 5000.00),
(2, 7200.00),
(3, 3100.00),
(4, 8500.00),
(5, 4300.00);