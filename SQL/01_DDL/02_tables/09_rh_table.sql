CREATE TABLE hr.position (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    description TEXT
);

CREATE TABLE hr.employee (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    phone VARCHAR(30),
    email VARCHAR(150),
    position_id INT,
    salary NUMERIC(12,2),

    CONSTRAINT fk_employee_position
        FOREIGN KEY (position_id)
        REFERENCES hr.position(id)
);

CREATE TABLE hr.payroll (
    id SERIAL PRIMARY KEY,
    employee_id INT,
    salary NUMERIC(12,2),
    payment_date DATE,

    CONSTRAINT fk_payroll_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr.employee(id)
);

CREATE TABLE hr.attendance (
    id SERIAL PRIMARY KEY,
    employee_id INT,
    date DATE,
    status VARCHAR(50),

    CONSTRAINT fk_attendance_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr.employee(id)
);

CREATE TABLE hr.vacation (
    id SERIAL PRIMARY KEY,
    employee_id INT,
    start_date DATE,
    end_date DATE,

    CONSTRAINT fk_vacation_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr.employee(id)
);