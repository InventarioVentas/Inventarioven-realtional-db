-- =========================
-- REPORTS REPORT
-- =========================

INSERT INTO reports.report
(name, description)
VALUES
('Monthly Sales Report', 'Shows monthly sales performance'),
('Inventory Report', 'Displays current inventory levels'),
('Customer Report', 'Contains customer activity information'),
('Purchase Report', 'Shows supplier purchases'),
('Employee Report', 'Displays employee performance data');


-- =========================
-- REPORTS STATISTIC
-- =========================

INSERT INTO reports.statistic
(type, value)
VALUES
('Total Sales', 25000.00),
('Total Purchases', 18000.00),
('Active Customers', 320.00),
('Products In Stock', 1500.00),
('Monthly Profit', 7000.00);


-- =========================
-- REPORTS DASHBOARD
-- =========================

INSERT INTO reports.dashboard
(name, description)
VALUES
('Admin Dashboard', 'Main administration dashboard'),
('Sales Dashboard', 'Sales monitoring dashboard'),
('Inventory Dashboard', 'Inventory control dashboard'),
('HR Dashboard', 'Human resources dashboard'),
('Financial Dashboard', 'Financial statistics dashboard');