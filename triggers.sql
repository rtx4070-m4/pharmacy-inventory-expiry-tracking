
USE pharmacy_db;
DELIMITER $$

CREATE TRIGGER expiry_alert_trigger
AFTER INSERT ON batches
FOR EACH ROW
BEGIN
    IF NEW.expiry_date <= DATE_ADD(CURDATE(), INTERVAL 30 DAY) THEN
        INSERT INTO expiry_alerts(batch_id)
        SELECT NEW.id
        WHERE NOT EXISTS (
            SELECT 1 FROM expiry_alerts WHERE batch_id = NEW.id
        );
    END IF;
END$$

DELIMITER ;
