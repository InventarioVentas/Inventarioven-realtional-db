-- =========================
-- INVENTORY WAREHOUSE
-- =========================

INSERT INTO inventory.warehouse
(name, location)
VALUES
('Main Warehouse', 'Neiva'),
('North Warehouse', 'Bogota'),
('South Warehouse', 'Medellin'),
('Central Warehouse', 'Cali'),
('West Warehouse', 'Barranquilla');


-- =========================
-- INVENTORY INVENTORY
-- =========================

INSERT INTO inventory.inventory
(product_id, warehouse_id, quantity)
VALUES
(1, 1, 50),
(2, 2, 30),
(3, 3, 80),
(4, 4, 20),
(5, 5, 40);


-- =========================
-- INVENTORY INVENTORY_MOVEMENT
-- =========================

INSERT INTO inventory.inventory_movement
(product_id, type, quantity)
VALUES
(1, 'ENTRY', 50),
(2, 'EXIT', 10),
(3, 'ENTRY', 80),
(4, 'ADJUSTMENT', 5),
(5, 'TRANSFER', 15);


-- =========================
-- INVENTORY BATCH
-- =========================

INSERT INTO inventory.batch
(product_id, batch_number, expiration_date)
VALUES
(1, 'BATCH001', '2027-01-01'),
(2, 'BATCH002', '2027-02-01'),
(3, 'BATCH003', '2027-03-01'),
(4, 'BATCH004', '2027-04-01'),
(5, 'BATCH005', '2027-05-01');


-- =========================
-- INVENTORY INVENTORY_ADJUSTMENT
-- =========================

INSERT INTO inventory.inventory_adjustment
(product_id, reason, quantity)
VALUES
(1, 'Damaged products', -2),
(2, 'Stock correction', 5),
(3, 'Lost products', -1),
(4, 'Inventory recount', 3),
(5, 'Expired products', -4);


-- =========================
-- INVENTORY TRANSFER
-- =========================

INSERT INTO inventory.transfer
(origin_id, destination_id)
VALUES
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 1);