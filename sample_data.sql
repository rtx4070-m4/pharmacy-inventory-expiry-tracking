
USE pharmacy_db;

INSERT INTO medications (name, manufacturer) VALUES
('Paracetamol', 'Cipla'),
('Ibuprofen', 'Sun Pharma');

INSERT INTO batches (medication_id, batch_number, quantity, expiry_date) VALUES
(1, 'PCM001', 100, DATE_ADD(CURDATE(), INTERVAL 10 DAY)),
(1, 'PCM002', 200, DATE_ADD(CURDATE(), INTERVAL 60 DAY)),
(2, 'IBU001', 150, DATE_ADD(CURDATE(), INTERVAL 5 DAY));
