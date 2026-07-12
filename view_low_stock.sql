CREATE VIEW low_stock AS 
SELECT m_name, stock FROM nmedicine
WHERE stock <= 100;