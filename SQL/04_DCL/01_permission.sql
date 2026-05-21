-- =====================================================
-- DCL 1 - GRANT PERMISSIONS TO SALES USER
-- =====================================================

GRANT SELECT, INSERT, UPDATE
ON sales.sale
TO seller_user;

GRANT SELECT, INSERT
ON sales.sale_detail
TO seller_user;

GRANT SELECT
ON products.product
TO seller_user;