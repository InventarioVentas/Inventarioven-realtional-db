-- =========================
-- SALES SALE
-- =========================

INSERT INTO sales.sale
(customer_id, user_id, total)
VALUES
(1, 1, 1500.00),
(2, 2, 2200.00),
(3, 3, 800.00),
(4, 4, 3200.00),
(5, 5, 1200.00);


-- =========================
-- SALES SALE_DETAIL
-- =========================

INSERT INTO sales.sale_detail
(sale_id, product_id, quantity, price)
VALUES
(1, 1, 1, 1200.00),
(2, 2, 1, 1500.00),
(3, 3, 2, 250.00),
(4, 4, 1, 3200.00),
(5, 5, 2, 500.00);


-- =========================
-- SALES INVOICE
-- =========================

INSERT INTO sales.invoice
(sale_id, invoice_number)
VALUES
(1, 'INV-001'),
(2, 'INV-002'),
(3, 'INV-003'),
(4, 'INV-004'),
(5, 'INV-005');


-- =========================
-- SALES PAYMENT_METHOD
-- =========================

INSERT INTO sales.payment_method
(name)
VALUES
('Cash'),
('Credit Card'),
('Debit Card'),
('Bank Transfer'),
('PayPal');


-- =========================
-- SALES PAYMENT
-- =========================

INSERT INTO sales.payment
(sale_id, payment_method_id, amount)
VALUES
(1, 1, 1500.00),
(2, 2, 2200.00),
(3, 3, 800.00),
(4, 4, 3200.00),
(5, 5, 1200.00);


-- =========================
-- SALES SALE_RETURN
-- =========================

INSERT INTO sales.sale_return
(sale_id, reason)
VALUES
(1, 'Defective product'),
(2, 'Wrong size'),
(3, 'Customer dissatisfaction'),
(4, 'Shipping damage'),
(5, 'Incorrect item');


-- =========================
-- SALES CART
-- =========================

INSERT INTO sales.cart
(customer_id)
VALUES
(1),
(2),
(3),
(4),
(5);


-- =========================
-- SALES CART_ITEM
-- =========================

INSERT INTO sales.cart_item
(cart_id, product_id, quantity)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(4, 4, 1),
(5, 5, 3);