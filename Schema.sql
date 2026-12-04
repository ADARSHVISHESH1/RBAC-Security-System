-- Database: rbac_db
-- Run these statements in pgAdmin 4 Query Tool after creating database 'rbac_db'

CREATE TABLE IF NOT EXISTS app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(128) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER',
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    action VARCHAR(150) NOT NULL,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Seed default accounts (Passwords hashed using SHA-256 with salt 'RBAC_2026_SECURE_SALT')
-- Default credentials: admin / admin123 | adarsh / user123
INSERT INTO app_users (username, password, role, status) VALUES
('admin', encode(sha256(('RBAC_2026_SECURE_SALTadmin123')::bytea), 'hex'), 'ADMIN', 'ACTIVE'),
('adarsh', encode(sha256(('RBAC_2026_SECURE_SALTuser123')::bytea), 'hex'), 'USER', 'ACTIVE')
ON CONFLICT (username) DO NOTHING;