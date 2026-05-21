CREATE OR REPLACE FUNCTION audit.audit_inventory()
RETURNS TRIGGER AS $$
BEGIN

    IF TG_OP = 'DELETE' THEN

        INSERT INTO audit.audit (
            user_id,
            action,
            affected_table,
            record_id,
            old_data
        )
        VALUES (
            1,
            TG_OP,
            'inventory',
            OLD.id,
            row_to_json(OLD)
        );

        RETURN OLD;

    ELSIF TG_OP = 'UPDATE' THEN

        INSERT INTO audit.audit (
            user_id,
            action,
            affected_table,
            record_id,
            old_data,
            new_data
        )
        VALUES (
            1,
            TG_OP,
            'inventory',
            NEW.id,
            row_to_json(OLD),
            row_to_json(NEW)
        );

        RETURN NEW;

    ELSIF TG_OP = 'INSERT' THEN

        INSERT INTO audit.audit (
            user_id,
            action,
            affected_table,
            record_id,
            new_data
        )
        VALUES (
            1,
            TG_OP,
            'inventory',
            NEW.id,
            row_to_json(NEW)
        );

        RETURN NEW;

    END IF;

END;
$$ LANGUAGE plpgsql;