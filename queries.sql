
SELECT m.name, b.batch_number, b.quantity, b.expiry_date
FROM batches b
JOIN medications m ON m.id = b.medication_id;

SELECT * FROM expiry_alerts;
