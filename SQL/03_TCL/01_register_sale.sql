-- =====================================================
-- TCL 1 - REGISTER A SALE TRANSACTION
-- =====================================================

BEGIN;

-- Insert a new sale
INSERT INTO sales.sale (
    customer_id,
    user_id,
    total
)
VALUES (
    1,
    1,
    2400.00
);

-- Insert sale details
INSERT INTO sales.sale_detail (
    sale_id,
    product_id,
    quantity,
    price
)
VALUES
(6, 1, 1, 1200.00),
(6, 2, 1, 1200.00);

-- Update product stock
UPDATE products.product
SET stock = stock - 1
WHERE id = 1;

UPDATE products.product
SET stock = stock - 1
WHERE id = 2;

COMMIT;