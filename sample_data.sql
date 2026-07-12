--Sample data for ncustomers table
INSERT INTO ncustomers (c_name, c_phone, c_address)
VALUES
("Ram","9876546754", "Kathmandu"),
("Hari","9765436254", "Lalitpur"),
("Sita","9876564637","Bhaktapur"),
("Gita","9876543210","Pokhara"),
("Shyam","9876549876", "Biratnagar");


--Sample data for nemployees table
INSERT INTO nemployees(emp_name, emp_department)
VALUES
('Shyam', 'Accounting'),
('Ramesh', 'Manager'),
('Rohit', 'Staff');

--Sample data of nsuppliers
INSERT INTO nsuppliers(sup_name, sup_phone)
VALUES
('DHC pharma', '1234567890'),
('ABC Medical Supplies', '0987654321'),
('XYZ Health Solutions', '5551234567'),
('MediCare Distributors', '4449876543'),
('Global Pharma Inc.', '3332221110');

--Sample data for nmedicine
INSERT INTO nmedicine(m_name, price, stock, expiry_date, sup_id)
VALUES
("Paracetamol","10.000", 100,"2025-12-31",1),
("Ibuprofen","30.000", 50,"2024-11-30", 2),
("Amoxicillin","60.000", 75,"2026-01-15",3),
("Cetirizine","60.000", 200,"2025-06-20", 4),
("Metformin","80.000", 150,"2024-09-10",5),
( "Flaxon","30.000", 80, "2028-10-12", 1),
("Sinex","30.000", 100,"2029-09-12", 2);

--Sample data for npurchases table
INSERT INTO npurchases (sup_id, p_date)
VALUES
(1, '2022-06-13'),
(2, '2024-05-29'),
(3, '2025-01-12'),
(4, '2026-03-13'),
(5, '2026-05-29');

--Sample data for npurchase_item table
INSERT INTO npurchase_item(p_id, m_id, quantity, cost_price)
VALUES
(1, 1, 10, 6),
(2, 2, 5, 18),
(1, 3, 10, 40),
(3, 4, 15, 30),
(4, 5, 8, 40),
(5, 6, 20, 22),
(2, 7, 15, 15);

--Sample data for nsales table
INSERT INTO nsales(c_id, emp_id, sale_date)
VALUE
(1 , 1, '2024-06-01'),
(2 , 2,'2025-06-02'),
(3 , 3, '2025-06-03'),
(4 , 1, '2025-06-04'),
(5 , 1, '2025-06-05');

--Sample data for nsale_item table
INSERT INTO nsale_item(sale_id, m_id, quantity, selling_price)
VALUES
(1, 1, 2, 10),
(2, 2, 1, 30),
(3, 3, 2, 60),
(4, 4, 1, 60),
(5, 5, 1, 80),
(1, 1, 5 ,10);