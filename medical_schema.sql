--Created ncustomers table
CREATE TABLE ncustomers(
    c_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    c_name VARCHAR(100) NOT NULL,
    c_phone VARCHAR CONSTRAINT chk_phone
    CHECK (LENGTH(c_phone) >= 10),
    c_address VARCHAR(100) NOT NULL
);

--Created nemployees table
CREATE TABLE nemployees(
    emp_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    emp_departmanet VARCHAR(50)
);

--Created table nsuppliers
CREATE TABLE nsuppliers(
    sup_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sup_name VARCHAR(100) NOT NULL,
    sup_phone VARCHAR(15) CONSTRAINT check_phone
    CHECK (LENGTH(sup_phone) >= 10) 
);

--Created table nmedicine
CREATE TABLE nmedicine(
    m_name VARCHAR(100) NOT NULL,
    price INT NOT NULL,
    stock INT NOT NULL,
    expiry_date DATE NOT NULL DEFAULT CURRENT_DATE,
    sup_id INT,
    FOREIGN KEY(sup_id) REFERENCES nsuppliers(sup_id)
);


--Created table for npurchases
CREATE TABLE npurchases(
    p_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sup_id INTEGER,
    FOREIGN KEY(sup_id) REFERENCES nsuppliers(sup_id),
    p_date DATE NOT NULL
);

--created table for npurchase_item
CREATE TABLE npurchase_item(
    p_id INTEGER,
    FOREIGN KEY(p_id) REFERENCES npurchases(p_id),
    m_id INTEGER,
    FOREIGN KEY(m_id) REFERENCES nmedicine(m_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    cost_price DECIMAL(5,2) NOT NULL
);

--Created table for nsales
CREATE TABLE nsales(
    sale_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    c_id INTEGER,
    FOREIGN KEY(c_id) REFERENCES ncustomers(c_id),
    emp_id INTEGER,
    FOREIGN KEY(emp_id) REFERENCES nemployees(emp_id),
    sale_date DATE NOT NULL
);

--Created table for nsale_item
CREATE TABLE nsale_item(
    si_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    m_id INTEGER,
    FOREIGN KEY(m_id) REFERENCES nmedicine(m_id),
    quantity INTEGER NOT NULL,
    selling_price DECIMAL(5,2) NOT NULL
);