CREATE OR REPLACE FUNCTION find_emp_dept(e_name VARCHAR)
RETURNS TABLE (emp_name VARCHAR, emp_department VARCHAR)
AS $$ 
BEGIN
RETURN QUERY
SELECT e.emp_name, e.emp_department FROM nemployees e
WHERE e.emp_name = e_name;
END;
$$ LANGUAGE PLPGSQL;