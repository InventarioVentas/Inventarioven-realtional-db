-- =====================================================
-- DCL 2 - GRANT FULL ACCESS TO ADMIN USER
-- =====================================================

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA security
TO admin_user;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA products
TO admin_user;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA sales
TO admin_user;