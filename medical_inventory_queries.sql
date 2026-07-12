--Total sales for each day between 1st June 2025 and 10th June 2025, including a grand total for the entire period.
SELECT s.sale_date, SUM(si.selling_price * si.quantity) AS total_selling_price FROM nsale_item si
JOIN nsales s
ON s.sale_id = si.sale_id
WHERE s.sale_date BETWEEN '2025-06-01' AND '2025-06-10'
GROUP BY ROLLUP(s.sale_date)
ORDER BY sum(si.selling_price);

--Total sales per customers
SELECT s.c_id, SUM(si.selling_price * si.quantity) AS total_sales FROM nsale_item si
JOIN nsales s
ON si.sale_id = s.sale_id
GROUP BY(s.c_id);

--Most selling medicine
SELECT m.m_name, SUM(si.quantity) AS total_quantity FROM nsale_item si
JOIN nmedicine m
ON si.m_id = m.m_id
GROUP BY m.m_name
ORDER BY sum(si.quantity) DESC 
LIMIT 1;


--LOW stock medicine
SELECT * FROM nmedicine
WHERE stock <= 100;

--Medicine expiring within 4 years
SELECT *
FROM nmedicine
WHERE expiry_date BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '4 years';

--Supplier history
SELECT s.sup_name, m.m_name, pi.quantity, pi.cost_price FROM npurchase_item pi
JOIN npurchases p
ON pi.p_id = p.p_id
JOIN nsuppliers s ON s.sup_id = p.sup_id 
JOIN nmedicine m
ON pi.m_id = m.m_id;

--BEST DELLING EMPLOYEE
SELECT e.emp_name, SUM(si.selling_price)FROM nsale_item si
JOIN nsales s ON s.sale_id = si.sale_id
JOIN nemployees e ON e.emp_id = s.emp_id
GROUP BY e.emp_name
ORDER BY SUM(si.selling_price) DESC LIMIT 1;