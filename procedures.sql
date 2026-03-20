
USE pharmacy_db;
DELIMITER $$

CREATE PROCEDURE DeductInventory(
    IN batchId INT,
    IN deductQty INT,
    OUT success BOOLEAN
)
BEGIN
    DECLARE currentQty INT;

    START TRANSACTION;

    SELECT quantity INTO currentQty
    FROM batches
    WHERE id = batchId
    FOR UPDATE;

    IF currentQty IS NULL OR currentQty < deductQty THEN
        SET success = FALSE;
        ROLLBACK;
    ELSE
        UPDATE batches
        SET quantity = quantity - deductQty
        WHERE id = batchId;

        INSERT INTO audit_logs(action, details)
        VALUES ('DEDUCT', CONCAT('Batch ', batchId, ' deducted by ', deductQty));

        SET success = TRUE;
        COMMIT;
    END IF;
END$$

DELIMITER ;
