CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES 
('Paracetamol 500mg', 'LOT001', '2025-12-01', 1000),
('Amoxicillin', 'LOT002', '2024-05-15', 500),
('Ibuprofen 400mg', 'LOT003', '2026-10-20', 2000),
('Paracetamol 250mg', 'LOT004', '2024-01-10', 1500);

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol 500mg' 
AND Expiry_Date < '2026-01-01';

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE '%cetamol%';

ALTER TABLE Pharmacy_Inventory ADD FULLTEXT(Drug_Name);

SELECT * FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Paracetamol' IN NATURAL LANGUAGE MODE);