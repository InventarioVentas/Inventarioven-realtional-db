-- =====================================================
-- TCL 3 - INVENTORY TRANSFER USING SAVEPOINT
-- =====================================================

BEGIN;

-- Remove products from origin warehouse
UPDATE inventory.inventory
SET quantity = quantity - 5
WHERE product_id = 1
AND warehouse_id = 1;

SAVEPOINT transfer_point;

-- Add products to destination warehouse
UPDATE inventory.inventory
SET quantity = quantity + 5
WHERE product_id = 1
AND warehouse_id = 2;

-- Confirm transaction
COMMIT;