CREATE TABLE security.role (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE security.permission (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    module VARCHAR(100),
    description TEXT,
    status BOOLEAN DEFAULT TRUE
);

CREATE TABLE security.role_permission (
    id SERIAL PRIMARY KEY,
    role_id INT,
    permission_id INT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_role_permission_role
        FOREIGN KEY (role_id)
        REFERENCES security.role(id),

    CONSTRAINT fk_role_permission_permission
        FOREIGN KEY (permission_id)
        REFERENCES security.permission(id)
);

CREATE TABLE security.user (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    phone VARCHAR(30),
    role_id INT,
    status BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_role
        FOREIGN KEY (role_id)
        REFERENCES security.role(id)
);

CREATE TABLE security.session (
    id SERIAL PRIMARY KEY,
    user_id INT,
    token TEXT NOT NULL,
    ip_address VARCHAR(100),
    device VARCHAR(150),
    start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP,
    status BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_session_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE security.recovery_token (
    id SERIAL PRIMARY KEY,
    user_id INT,
    token TEXT UNIQUE NOT NULL,
    expiration_date TIMESTAMP,
    used BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_recovery_token_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE security.login_log (
    id SERIAL PRIMARY KEY,
    user_id INT,
    attempted_email VARCHAR(150),
    ip_address VARCHAR(100),
    successful BOOLEAN,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_login_log_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

CREATE TABLE security.security_audit (
    id SERIAL PRIMARY KEY,
    user_id INT,
    action VARCHAR(200),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_security_audit_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);

