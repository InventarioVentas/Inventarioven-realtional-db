-- =========================
-- PURCHASES PURCHASE
-- =========================

INSERT INTO purchases.purchase
(supplier_id, total)
VALUES
(1, 5000.00),
(2, 7200.00),
(3, 3100.00),
(4, 8500.00),
(5, 4300.00);


-- =========================
-- PURCHASES PURCHASE_DETAIL
-- =========================

INSERT INTO purchases.purchase_detail
(purchase_id, product_id, quantity, price)
VALUES
(1, 1, 10, 500.00),
(2, 2, 8, 900.00),
(3, 3, 15, 200.00),
(4, 4, 5, 1700.00),
(5, 5, 12, 350.00);


-- =========================
-- PURCHASES PURCHASE_ORDER
-- =========================

INSERT INTO purchases.purchase_order
(supplier_id, status)
VALUES
(1, 'Pending'),
(2, 'Approved'),
(3, 'Delivered'),
(4, 'Cancelled'),
(5, 'In Process');


-- =========================
-- PURCHASES PURCHASE_RECEIPT
-- =========================

INSERT INTO purchases.purchase_receipt
(purchase_id)
VALUES
(1),
(2),
(3),
(4),
(5);


-- =========================
-- PURCHASES PURCHASE_RETURN
-- =========================

INSERT INTO purchases.purchase_return
(purchase_id, reason)
VALUES
(1, 'Damaged products'),
(2, 'Incorrect quantity'),
(3, 'Expired products'),
(4, 'Wrong product delivered'),
(5, 'Packaging issues');