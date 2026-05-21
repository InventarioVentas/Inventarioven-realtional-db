-- =========================
-- USERS_MODULE USER_STATUS
-- =========================

INSERT INTO users_module.user_status
(name, description)
VALUES
('Active', 'User account is active'),
('Inactive', 'User account is inactive'),
('Suspended', 'User temporarily suspended'),
('Pending', 'Pending account verification'),
('Blocked', 'Blocked due to security issues');


-- =========================
-- USERS_MODULE USER_PROFILE
-- =========================

INSERT INTO users_module.user_profile
(user_id, profile_picture, birth_date, gender, address, biography)
VALUES
(1, 'profile1.jpg', '2000-01-10', 'Male', 'Neiva', 'System administrator'),
(2, 'profile2.jpg', '1998-05-20', 'Male', 'Bogota', 'Sales manager'),
(3, 'profile3.jpg', '2001-08-15', 'Female', 'Medellin', 'Main seller'),
(4, 'profile4.jpg', '1997-03-11', 'Male', 'Cali', 'Inventory manager'),
(5, 'profile5.jpg', '2002-12-01', 'Female', 'Barranquilla', 'Customer support');


-- =========================
-- USERS_MODULE USER_SETTING
-- =========================

INSERT INTO users_module.user_setting
(user_id, language, theme, receive_notifications, time_zone)
VALUES
(1, 'es', 'dark', TRUE, 'America/Bogota'),
(2, 'en', 'light', TRUE, 'America/New_York'),
(3, 'es', 'dark', FALSE, 'America/Bogota'),
(4, 'fr', 'light', TRUE, 'Europe/Paris'),
(5, 'es', 'dark', TRUE, 'America/Lima');


-- =========================
-- USERS_MODULE USER_ACTIVITY
-- =========================

INSERT INTO users_module.user_activity
(user_id, action, module, description, ip_address)
VALUES
(1, 'LOGIN', 'Security', 'Successful login', '192.168.1.1'),
(2, 'CREATE PRODUCT', 'Products', 'Created a new product', '192.168.1.2'),
(3, 'UPDATE SALE', 'Sales', 'Updated sale information', '192.168.1.3'),
(4, 'DELETE INVENTORY', 'Inventory', 'Deleted inventory record', '192.168.1.4'),
(5, 'GENERATE REPORT', 'Reports', 'Generated monthly report', '192.168.1.5');


-- =========================
-- USERS_MODULE EMPLOYEE_USER
-- =========================

INSERT INTO users_module.employee_user
(user_id, employee_id)
VALUES
(1, 101),
(2, 102),
(3, 103),
(4, 104),
(5, 105);