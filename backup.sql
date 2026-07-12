CREATE TABLE bankdata(
    emp_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fname VARCHAR(100) NOT NULL,
    lname VARCHAR(100) NOT  NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    dept VARCHAR(100),
    salary DECIMAL(10,3) DEFAULT 30000.000,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE
);


INSERT INTO bankdata(fname,lname,email,dept,salary,hire_date)
VALUES
( 'Raj', 'Sharma', 'raj.sharma@example.com', 'IT', 50000.00, '2020-01-15'),
( 'Priya', 'Singh', 'priya.singh@example.com', 'HR', 45000.00, '2019-03-22'),
( 'Arjun', 'Verma', 'arjun.verma@example.com', 'IT', 55000.00, '2021-06-01'),
( 'Suman', 'Patel', 'suman.patel@example.com', 'Finance', 60000.00, '2018-07-30'),
( 'Kavita', 'Rao', 'kavita.rao@example.com', 'HR', 47000.00, '2020-11-10'),
( 'Amit', 'Gupta', 'amit.gupta@example.com', 'Marketing', 52000.00, '2020-09-25'),
( 'Neha', 'Desai', 'neha.desai@example.com', 'IT', 48000.00, '2019-05-18'),
( 'Rahul', 'Kumar', 'rahul.kumar@example.com', 'IT', 53000.00, '2021-02-14'),
( 'Anjali', 'Mehta', 'anjali.mehta@example.com', 'Finance', 61000.00, '2018-12-03'),


--Find no of employees in each dept?
SELECT dept, COUNT(emp_id) FROM bankdata GROUP BY dept;

--Find total no of employees?
SELECT COUNT(emp_id) FROM bankdata;

--Find minimum salary of the employee?
SELECT * FROM bankdata ORDER BY salary ASC LIMIT(1);

--Find average salary paying in each dept?
SELECT dept, AVG(salary) FROM bankdata GROUP BY dept;

--Find total no of emp in database?
SELECT COUNT(emp_id) FROM bankdata;

--Find total no of employee in each dept?
SELECT dept, COUNT(emp_id) FROM bankdata GROUP BY dept;

--Find total salary paying in IT dept?
SELECT SUM(salary) FROM bankdata WHERE dept='IT';

--Find average salary paying in each dept?
SELECT dept,AVG(salary) FROM bankdata GROUP BY dept;

--Find different types of dept in database?
SELECT DISTINCT(dept) FROM bankdata;

--Display records from low to high salary?
SELECT * FROM bankdata ORDER BY salary ASC;

--Top 3 records of TABLE?
SELECT * FROM bankdata LIMIT(3);

--Records of employee whose name starts with A?
SELECT * FROM bankdata
WHERE fname LIKE('A%');

--Record of employee whose lname has length 4?
SELECT * FROM bankdata
WHERE LENGTH(lname) = 4;

--Add constraint or limit ?
CREATE TABLE name_of_table
(
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(15) 
    constraint mob_is_less_than_10
    CHECK(LENGTH(contact)>=10); 
    )




SELECT
CASE
    WHEN salary > 55000 THEN 'HIGH'
    WHEN salary BETWEEN 48000 AND 55000 THEN 'MID'
    ELSE 'LOW'
END AS emp_stat ,COUNT(emp_id) FROM bankdata GROUP BY emp_stat; 

SELECT c.c_name,
 o.o_id,
  o.o_date,
   p.p_name,
   oi.quantity,
    p.price,
    (oi.quantity*p.price) AS total_price
     FROM order_items oi
INNER JOIN products p
ON oi.p_id = p.p_id
INNER JOIN orders o 
ON oi.o_id = o.o_id
INNER JOIN customers c
ON o.c_id = c.c_id;


SELECT COALESCE(c_name,'TOTAL'), SUM(total_price) FROM shop_info
    
     GROUP BY ROLLUP(c_name)
     ORDER BY(SUM(total_price));


CREATE OR REPLACE PROCEDURE add_emp(
     p_fname VARCHAR(100),
     p_lname VARCHAR(100),
     p_email VARCHAR(100),
     p_dept VARCHAR(40),
     p_salary INT,
     p_hire_date DATE
)
LANGUAGE plpgsql
AS $$
     BEGIN
     INSERT INTO bankdata(fname,lname,email,dept,salary,hire_date)
     VALUES
     (p_fname,p_lname,p_email,p_dept,p_salary,p_hire_date);
     END;
     $$;


CREATE OR REPLACE FUNCTION emp_with_max_salary(p_dept_name VARCHAR)
RETURNS TABLE(fname VARCHAR, dept VARCHAR, salary NUMERIC)
AS $$
BEGIN
     RETURN QUERY
     SELECT b.fname, b.dept, b.salary FROM bankdata b
     WHERE b.dept = p_dept_name AND
     b.salary = (SELECT MAX(bnk.salary) FROM bankdata bnk
               WHERE bnk.dept = p_dept_name
     );
END;
$$ LANGUAGE plpgsql;  