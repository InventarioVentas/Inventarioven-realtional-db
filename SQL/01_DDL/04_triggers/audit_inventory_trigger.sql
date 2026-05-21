CREATE TRIGGER trg_audit_inventory
AFTER INSERT OR UPDATE OR DELETE
ON inventory.inventory
FOR EACH ROW
EXECUTE FUNCTION audit.audit_inventory();