-- =========================
-- SECURITY ROLE
-- =========================

INSERT INTO security.role (name, description, status)
VALUES
('Administrator', 'Full access to the system', TRUE),
('Manager', 'Manages operations', TRUE),
('Seller', 'Handles sales', TRUE),
('Warehouse', 'Controls inventory', TRUE),
('Support', 'Customer support assistant', TRUE);


-- =========================
-- SECURITY PERMISSION
-- =========================

INSERT INTO security.permission (name, module, description, status)
VALUES
('Create User', 'Security', 'Allows creating users', TRUE),
('Edit Product', 'Products', 'Allows editing products', TRUE),
('View Sales', 'Sales', 'Allows viewing sales', TRUE),
('Manage Inventory', 'Inventory', 'Allows managing inventory', TRUE),
('Generate Reports', 'Reports', 'Allows generating reports', TRUE);


-- =========================
-- SECURITY ROLE_PERMISSION
-- =========================

INSERT INTO security.role_permission (role_id, permission_id)
VALUES
(1,1),
(1,2),
(2,3),
(4,4),
(5,5);


-- =========================
-- SECURITY USER
-- =========================

INSERT INTO security.user
(first_name, last_name, email, password, phone, role_id, status, last_login)
VALUES
('Jhon', 'Marin', 'jhon@gmail.com', '123456', '3001111111', 1, TRUE, CURRENT_TIMESTAMP),
('Carlos', 'Lopez', 'carlos@gmail.com', '123456', '3002222222', 2, TRUE, CURRENT_TIMESTAMP),
('Laura', 'Perez', 'laura@gmail.com', '123456', '3003333333', 3, TRUE, CURRENT_TIMESTAMP),
('Andres', 'Gomez', 'andres@gmail.com', '123456', '3004444444', 4, TRUE, CURRENT_TIMESTAMP),
('Sofia', 'Ruiz', 'sofia@gmail.com', '123456', '3005555555', 5, TRUE, CURRENT_TIMESTAMP);


-- =========================
-- SECURITY SESSION
-- =========================

INSERT INTO security.session
(user_id, token, ip_address, device, expiration_date, status)
VALUES
(1, 'TOKEN001', '192.168.1.1', 'Windows PC', '2026-12-31', TRUE),
(2, 'TOKEN002', '192.168.1.2', 'Android Phone', '2026-12-31', TRUE),
(3, 'TOKEN003', '192.168.1.3', 'iPhone', '2026-12-31', TRUE),
(4, 'TOKEN004', '192.168.1.4', 'Laptop', '2026-12-31', TRUE),
(5, 'TOKEN005', '192.168.1.5', 'Tablet', '2026-12-31', TRUE);


-- =========================
-- SECURITY RECOVERY_TOKEN
-- =========================

INSERT INTO security.recovery_token
(user_id, token, expiration_date, used)
VALUES
(1, 'REC001', '2026-06-01', FALSE),
(2, 'REC002', '2026-06-02', TRUE),
(3, 'REC003', '2026-06-03', FALSE),
(4, 'REC004', '2026-06-04', FALSE),
(5, 'REC005', '2026-06-05', TRUE);


-- =========================
-- SECURITY LOGIN_LOG
-- =========================

INSERT INTO security.login_log
(user_id, attempted_email, ip_address, successful, description)
VALUES
(1, 'jhon@gmail.com', '192.168.1.1', TRUE, 'Successful login'),
(2, 'carlos@gmail.com', '192.168.1.2', FALSE, 'Incorrect password'),
(3, 'laura@gmail.com', '192.168.1.3', TRUE, 'Successful login'),
(4, 'andres@gmail.com', '192.168.1.4', FALSE, 'Blocked account'),
(5, 'sofia@gmail.com', '192.168.1.5', TRUE, 'Successful login');


-- =========================
-- SECURITY SECURITY_AUDIT
-- =========================

INSERT INTO security.security_audit
(user_id, action, description)
VALUES
(1, 'CREATE USER', 'Created a new user'),
(2, 'UPDATE PRODUCT', 'Updated product price'),
(3, 'DELETE SALE', 'Deleted a sale'),
(4, 'LOGIN ATTEMPT', 'Failed login attempt'),
(5, 'GENERATE REPORT', 'Generated monthly report');