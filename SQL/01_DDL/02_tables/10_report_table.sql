CREATE TABLE reports.report (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reports.statistic (
    id SERIAL PRIMARY KEY,
    type VARCHAR(100),
    value NUMERIC(12,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reports.dashboard (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    description TEXT
);