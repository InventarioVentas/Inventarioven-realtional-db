CREATE TABLE audit.audit (
    id SERIAL PRIMARY KEY,
    user_id INT,
    action VARCHAR(50),
    affected_table VARCHAR(100),
    record_id INT,
    old_data JSONB,
    new_data JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_user
        FOREIGN KEY (user_id)
        REFERENCES security.user(id)
);