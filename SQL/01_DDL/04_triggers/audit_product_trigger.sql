CREATE TRIGGER trg_audit_product
AFTER INSERT OR UPDATE OR DELETE
ON products.product
FOR EACH ROW
EXECUTE FUNCTION audit.audit_product();