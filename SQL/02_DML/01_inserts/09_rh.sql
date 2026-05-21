-- =========================
-- HR POSITION
-- =========================

INSERT INTO hr.position
(name, description)
VALUES
('Administrator', 'System administration and management'),
('Sales Manager', 'Responsible for sales operations'),
('Warehouse Assistant', 'Handles inventory and stock'),
('Customer Support', 'Provides customer assistance'),
('Accountant', 'Handles financial operations');


-- =========================
-- HR EMPLOYEE
-- =========================

INSERT INTO hr.employee
(name, phone, email, position_id, salary)
VALUES
('Carlos Ruiz', '3001111111', 'carlos@company.com', 1, 4500.00),
('Maria Lopez', '3002222222', 'maria@company.com', 2, 3800.00),
('Juan Perez', '3003333333', 'juan@company.com', 3, 2500.00),
('Ana Torres', '3004444444', 'ana@company.com', 4, 2700.00),
('Luis Gomez', '3005555555', 'luis@company.com', 5, 4000.00);


-- =========================
-- HR PAYROLL
-- =========================

INSERT INTO hr.payroll
(employee_id, salary, payment_date)
VALUES
(1, 4500.00, '2026-05-01'),
(2, 3800.00, '2026-05-01'),
(3, 2500.00, '2026-05-01'),
(4, 2700.00, '2026-05-01'),
(5, 4000.00, '2026-05-01');


-- =========================
-- HR ATTENDANCE
-- =========================

INSERT INTO hr.attendance
(employee_id, date, status)
VALUES
(1, '2026-05-10', 'Present'),
(2, '2026-05-10', 'Absent'),
(3, '2026-05-10', 'Late'),
(4, '2026-05-10', 'Present'),
(5, '2026-05-10', 'Present');


-- =========================
-- HR VACATION
-- =========================

INSERT INTO hr.vacation
(employee_id, start_date, end_date)
VALUES
(1, '2026-06-01', '2026-06-10'),
(2, '2026-07-05', '2026-07-15'),
(3, '2026-08-01', '2026-08-08'),
(4, '2026-09-12', '2026-09-20'),
(5, '2026-10-03', '2026-10-12');