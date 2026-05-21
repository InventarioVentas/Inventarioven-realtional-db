-- =========================
-- PRODUCTS CATEGORY
-- =========================

INSERT INTO products.category
(name, description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothing', 'Fashion and apparel'),
('Home', 'Home and kitchen products'),
('Sports', 'Sports equipment'),
('Books', 'Educational and reading material');


-- =========================
-- PRODUCTS SUBCATEGORY
-- =========================

INSERT INTO products.subcategory
(category_id, name, description)
VALUES
(1, 'Laptops', 'Portable computers'),
(1, 'Smartphones', 'Mobile devices'),
(2, 'Shoes', 'Footwear products'),
(3, 'Furniture', 'Home furniture'),
(4, 'Gym Equipment', 'Fitness equipment');


-- =========================
-- PRODUCTS BRAND
-- =========================

INSERT INTO products.brand
(name)
VALUES
('Samsung'),
('Apple'),
('Nike'),
('HP'),
('Adidas');


-- =========================
-- PRODUCTS PRODUCT
-- =========================

INSERT INTO products.product
(name, description, price, stock, brand_id, subcategory_id, status)
VALUES
('Galaxy S24', 'Samsung smartphone', 1200.00, 15, 1, 2, TRUE),
('iPhone 15', 'Apple smartphone', 1500.00, 10, 2, 2, TRUE),
('Nike Air Max', 'Running shoes', 250.00, 30, 3, 3, TRUE),
('HP Pavilion', 'Laptop computer', 3200.00, 8, 4, 1, TRUE),
('Adidas Bench', 'Gym bench equipment', 500.00, 12, 5, 5, TRUE);


-- =========================
-- PRODUCTS PRODUCT_IMAGE
-- =========================

INSERT INTO products.product_image
(product_id, url)
VALUES
(1, 'galaxy.jpg'),
(2, 'iphone.jpg'),
(3, 'nike.jpg'),
(4, 'hp.jpg'),
(5, 'adidas.jpg');


-- =========================
-- PRODUCTS PRODUCT_ATTRIBUTE
-- =========================

INSERT INTO products.product_attribute
(product_id, name, value)
VALUES
(1, 'Color', 'Black'),
(2, 'Storage', '256GB'),
(3, 'Size', '42'),
(4, 'RAM', '16GB'),
(5, 'Material', 'Steel');


-- =========================
-- PRODUCTS PRICE_HISTORY
-- =========================

INSERT INTO products.price_history
(product_id, old_price, new_price)
VALUES
(1, 1100.00, 1200.00),
(2, 1400.00, 1500.00),
(3, 220.00, 250.00),
(4, 3000.00, 3200.00),
(5, 450.00, 500.00);


-- =========================
-- PRODUCTS BARCODE
-- =========================

INSERT INTO products.barcode
(product_id, code)
VALUES
(1, '100000001'),
(2, '100000002'),
(3, '100000003'),
(4, '100000004'),
(5, '100000005');


-- =========================
-- PRODUCTS PRODUCT_TAG
-- =========================

INSERT INTO products.product_tag
(product_id, tag)
VALUES
(1, 'Smartphone'),
(2, 'Premium'),
(3, 'Running'),
(4, 'Gaming'),
(5, 'Fitness');


-- =========================
-- PRODUCTS SUPPLIER
-- =========================

INSERT INTO products.supplier
(name, phone, email, address)
VALUES
('Tech Supplies', '3001111111', 'tech@gmail.com', 'Street 10'),
('Global Electronics', '3002222222', 'global@gmail.com', 'Avenue 20'),
('Nike Distribution', '3003333333', 'nike@gmail.com', 'Street 30'),
('HP Business', '3004444444', 'hp@gmail.com', 'Avenue 40'),
('Fitness World', '3005555555', 'fitness@gmail.com', 'Street 50');


-- =========================
-- PRODUCTS PRODUCT_SUPPLIER
-- =========================

INSERT INTO products.product_supplier
(product_id, supplier_id)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5);


-- =========================
-- PRODUCTS SUPPLIER_CONTACT
-- =========================

INSERT INTO products.supplier_contact
(supplier_id, name, phone, email)
VALUES
(1, 'Carlos Diaz', '3101111111', 'carlos@tech.com'),
(2, 'Maria Lopez', '3102222222', 'maria@global.com'),
(3, 'Juan Perez', '3103333333', 'juan@nike.com'),
(4, 'Ana Torres', '3104444444', 'ana@hp.com'),
(5, 'Luis Gomez', '3105555555', 'luis@fitness.com');


-- =========================
-- PRODUCTS SUPPLIER_CONTRACT
-- =========================

INSERT INTO products.supplier_contract
(supplier_id, start_date, end_date, description)
VALUES
(1, '2026-01-01', '2026-12-31', 'Technology supply contract'),
(2, '2026-02-01', '2026-11-30', 'Electronics distribution agreement'),
(3, '2026-03-01', '2026-10-31', 'Sports products contract'),
(4, '2026-04-01', '2026-09-30', 'Computer equipment agreement'),
(5, '2026-05-01', '2026-08-31', 'Fitness equipment contract');


-- =========================
-- PRODUCTS SUPPLIER_PAYMENT
-- =========================

INSERT INTO products.supplier_payment
(supplier_id, amount)
VALUES
(1, 5000.00),
(2, 7200.00),
(3, 3100.00),
(4, 8500.00),
(5, 4300.00);