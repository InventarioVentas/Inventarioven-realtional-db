-- =========================
-- UPDATE SECURITY USER
-- =========================

UPDATE security.user
SET phone = '3119999999'
WHERE id = 1;


-- =========================
-- UPDATE SECURITY ROLE
-- =========================

UPDATE security.role
SET description = 'Complete system administration access'
WHERE id = 1;


-- =========================
-- UPDATE CUSTOMERS CUSTOMER
-- =========================

UPDATE customers.customer
SET email = 'newmail@gmail.com'
WHERE id = 2;


-- =========================
-- UPDATE CUSTOMERS CUSTOMER_TYPE
-- =========================

UPDATE customers.customer_type
SET discount = 30.00
WHERE id = 4;


-- =========================
-- UPDATE PRODUCTS PRODUCT
-- =========================

UPDATE products.product
SET price = 1350.00
WHERE id = 1;


-- =========================
-- UPDATE PRODUCTS BRAND
-- =========================

UPDATE products.brand
SET name = 'Apple Inc'
WHERE id = 2;


-- =========================
-- UPDATE SUPPLIERS SUPPLIER
-- =========================

UPDATE suppliers.supplier
SET phone = '3208888888'
WHERE id = 3;


-- =========================
-- UPDATE INVENTORY INVENTORY
-- =========================

UPDATE inventory.inventory
SET quantity = 100
WHERE id = 2;


-- =========================
-- UPDATE PURCHASES PURCHASE_ORDER
-- =========================

UPDATE purchases.purchase_order
SET status = 'Completed'
WHERE id = 5;


-- =========================
-- UPDATE SALES SALE
-- =========================

UPDATE sales.sale
SET total = 1800.00
WHERE id = 1;