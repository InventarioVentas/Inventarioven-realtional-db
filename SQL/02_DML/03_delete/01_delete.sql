-- =========================
-- DELETE SALES CART_ITEM
-- =========================

DELETE FROM sales.cart_item
WHERE id = 5;


-- =========================
-- DELETE SALES SALE_RETURN
-- =========================

DELETE FROM sales.sale_return
WHERE id = 4;


-- =========================
-- DELETE PURCHASES PURCHASE_RETURN
-- =========================

DELETE FROM purchases.purchase_return
WHERE id = 3;


-- =========================
-- DELETE INVENTORY INVENTORY_ADJUSTMENT
-- =========================

DELETE FROM inventory.inventory_adjustment
WHERE id = 2;


-- =========================
-- DELETE PRODUCTS PRODUCT_TAG
-- =========================

DELETE FROM products.product_tag
WHERE id = 1;


-- =========================
-- DELETE PRODUCTS PRODUCT_IMAGE
-- =========================

DELETE FROM products.product_image
WHERE id = 5;


-- =========================
-- DELETE CUSTOMERS CUSTOMER_HISTORY
-- =========================

DELETE FROM customers.customer_history
WHERE id = 4;


-- =========================
-- DELETE USERS_MODULE USER_ACTIVITY
-- =========================

DELETE FROM users_module.user_activity
WHERE id = 3;


-- =========================
-- DELETE SECURITY LOGIN_LOG
-- =========================

DELETE FROM security.login_log
WHERE id = 2;


-- =========================
-- DELETE REPORTS DASHBOARD
-- =========================

DELETE FROM reports.dashboard
WHERE id = 5;