-- =====================================================
-- TCL 2 - PURCHASE TRANSACTION WITH ROLLBACK
-- =====================================================

BEGIN;

-- Insert purchase
INSERT INTO purchases.purchase (
    supplier_id,
    total
)
VALUES (
    2,
    5000.00
);

-- Insert purchase detail
INSERT INTO purchases.purchase_detail (
    purchase_id,
    product_id,
    quantity,
    price
)
VALUES (
    6,
    3,
    10,
    500.00
);

-- Update inventory
UPDATE inventory.inventory
SET quantity = quantity + 10
WHERE product_id = 3;

-- Undo all changes
ROLLBACK;