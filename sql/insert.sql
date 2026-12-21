-- to show off the two tables columns and rows USE this cmds and never forget the ; and exec each one of the in diff line
DESCRIBE couriers;
DESCRIBE deliveries;

-- if u find out something isnt good about ur table and u want to change u have to follow it steps first

SELECT COUNT(*) FROM couriers;
SELECT COUNT(*) FROM deliveries;

-- why ? because we need to verify is there is any data jsut to be more carefull with change anything in future
 
-- inserting the data in the two tables;
INSERT INTO couriers (nom, phone, vehicle_type, description)
    VALUES
    ('Youssef Amrani', '0612345678', 'motorcycle', 'Fast delivery specialist'),
    ('Hamza Alaoui', '0623456789', 'car', 'Handles large packages'),
    ('Omar Bennani', '0634567890', 'motorcycle', 'Experienced city courier'),
    ('Mehdi Tazi', '0645678901', 'car', 'Responsible for long-distance deliveries'),
    ('Anas Fassi', '0656789012', 'motorcycle', 'Express delivery specialist'),
    ('Karim Idrissi', '0667890123', 'car', 'Handles business deliveries');

INSERT INTO deliveries
    (order_reference, description, amount, status, delivery_date, courier_id)
    VALUES
    ('ORD-001', 'Food package delivery', 35.500, 'delivered', '2026-09-05', 1),
    ('ORD-002', 'Electronics package', 80.000, 'delivered', '2026-09-08', 2),
    ('ORD-003', 'Clothing delivery', 25.000, 'pending', '2026-09-12', 3),
    ('ORD-004', 'Documents delivery', 15.000, 'delivered', '2026-09-15', 4),
    ('ORD-005', 'Furniture delivery', 120.000, 'pending', '2026-09-20', 5),
    ('ORD-006', 'Book package', 20.000, 'delivered', '2026-09-25', 6),
    
    ('ORD-007', 'Grocery delivery', 45.000, 'delivered', '2026-10-02', 1),
    ('ORD-008', 'Computer accessories', 65.000, 'pending', '2026-10-05', 2),
    ('ORD-009', 'Shoes delivery', 30.000, 'delivered', '2026-10-09', 3),
    ('ORD-010', 'Office supplies', 55.000, 'pending', '2026-10-12', 4),
    ('ORD-011', 'Kitchen equipment', 90.000, 'delivered', '2026-10-17', 5),
    ('ORD-012', 'Personal documents', 18.000, 'delivered', '2026-10-23', 6),
    
    ('ORD-013', 'Phone delivery', 75.000, 'delivered', '2026-11-01', 1),
    ('ORD-014', 'Clothing package', 40.000, 'pending', '2026-11-04', 2),
    ('ORD-015', 'Food package', 28.000, 'delivered', '2026-11-08', 3),
    ('ORD-016', 'Computer delivery', 110.000, 'delivered', '2026-11-12', 4),
    ('ORD-017', 'Home accessories', 60.000, 'pending', '2026-11-18', 5),
    ('ORD-018', 'Book delivery', 22.000, 'delivered', '2026-11-25', 6),
    
    ('ORD-019', 'Grocery package', 38.000, 'pending', '2026-12-02', 1),
    ('ORD-020', 'Electronic device', 95.000, 'delivered', '2026-12-04', 2),
    ('ORD-021', 'Shoes package', 32.000, 'delivered', '2026-12-06', 3),
    ('ORD-022', 'Office documents', 16.000, 'pending', '2026-12-09', 4),
    ('ORD-023', 'Furniture package', 140.000, 'delivered', '2026-12-11', 5),
    ('ORD-024', 'Clothing delivery', 42.000, 'pending', '2026-12-13', 6),
    
    ('ORD-025', 'Food delivery', 33.000, 'delivered', '2026-12-14', 1),
    ('ORD-026', 'Computer accessories', 70.000, 'pending', '2026-12-15', 2),
    ('ORD-027', 'Document package', 19.000, 'delivered', '2026-12-16', 3),
    ('ORD-028', 'Kitchen package', 85.000, 'pending', '2026-12-17', 4),
    ('ORD-029', 'Phone accessories', 27.000, 'delivered', '2026-12-17', 5),
    ('ORD-030', 'Book package', 21.000, 'pending', '2026-12-17', 6);

-- count the couries
SELECT COUNT(*) AS total_couriers FROM couriers;
-- count the deliveries
SELECT COUNT(*) AS total_deliveries FROM deliveries;

-- look if there is invalid id from couriers table

 SELECT * FROM deliveries WHERE courier_id NOT IN (SELECT id FROM couriers);

-- check status
SELECT status, COUNT(*) AS total
FROM deliveries
GROUP BY status;

-- Verify your couriers and deliveries counts

SELECT COUNT(*) AS total_couriers
FROM couriers;

SELECT COUNT(*) AS total_deliveries
FROM deliveries;

-- update a column in table.

 UPDATE deliveries SET status = 'delivered' WHERE id = 19;

-- if u wanna delete a row

DELETE FROM deliveries WHERE id = 19;

-- if u wanna check if the row affected you should see empty set

SELECT status FROM deliveries WHERE id = 19;

-- if u wanna calcul la sum

SELECT SUM(amount) AS total FROM deliveries;

-- if u wanna calcul average

SELECT AVG(amount) AS total FROM deliveries;

-- if u wanna get max

SELECT MAX(amount) AS total FROM deliveries;

-- if u wanna get min

SELECT MIN(amount) AS total FROM deliveries;

-- if u wanna get amount greater 500 dh 

SELECT amount FROM deliveries WHERE amount > 500

-- if u wanna display status delivered

SELECT * FROM deliveries WHERE status = 'delivered';

-- if u wanna display status pending

SELECT * FROM deliveries WHERE status = 'pending';

-- if u  wanna sort by date 

SELECT *
FROM deliveries
WHERE delivery_date BETWEEN '2026-09-01' AND '2026-09-30';

-- if u wanna check by a word if word% Starts with word if its %word ends with it %word% if its start or ends.

SELECT * FROM deliveries WHERE description LIKE 'package%';

-- if u wanna sort it from big to little

SELECT * FROM deliveries ORDER BY amount DESC;

-- if u want certaine data you can limit it

SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;

-- another ex 

SELECT * FROM deliveries ORDER BY amount DESC LIMIT 10;

-- calcul some of a culmn
SELECT SUM(amount) AS total FROM deliveries WHERE status = 'delivered';

-- another ex 
SELECT SUM(amount) AS total FROM deliveries WHERE status = 'delivered';

--combine those commands we exec before 

SELECT SUM(amount) AS monthly_total FROM deliveries
WHERE status = 'delivered'
AND delivery_date BETWEEN '2026-09-01' AND '2026-09-30';

-- Number of deliveries during a specific month

SELECT COUNT(*) AS monthly_deliveries
FROM deliveries
WHERE delivery_date BETWEEN '2026-09-01' AND '2026-09-30';
