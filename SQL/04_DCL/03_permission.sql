-- =====================================================
-- DCL 3 - REVOKE PERMISSIONS
-- =====================================================

REVOKE DELETE
ON products.product
FROM seller_user;

REVOKE UPDATE
ON security.user
FROM seller_user;

REVOKE ALL PRIVILEGES
ON security.audit
FROM guest_user;