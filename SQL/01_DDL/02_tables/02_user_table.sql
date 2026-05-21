CREATE TABLE users_module.user_status (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_module.user_profile (
    id SERIAL PRIMARY KEY,
    user_id INT UNIQUE,
    profile_picture TEXT,
    birth_date DATE,
    gender VARCHAR(30),
    address TEXT,
    biography TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_profile_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE users_module.user_setting (
    id SERIAL PRIMARY KEY,
    user_id INT,
    language VARCHAR(20) DEFAULT 'es',
    theme VARCHAR(20) DEFAULT 'light',
    receive_notifications BOOLEAN DEFAULT TRUE,
    time_zone VARCHAR(50),

    CONSTRAINT fk_user_setting_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE users_module.user_activity (
    id SERIAL PRIMARY KEY,
    user_id INT,
    action VARCHAR(200),
    module VARCHAR(100),
    description TEXT,
    ip_address VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_activity_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE users_module.employee_user (
    id SERIAL PRIMARY KEY,
    user_id INT UNIQUE,
    employee_id INT UNIQUE,

    CONSTRAINT fk_employee_user_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);