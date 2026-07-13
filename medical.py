import psycopg2
conn = psycopg2.connect(
    database= "postgres",
    user= "postgres",
    password= "801788",
    host= "localhost",
    port= "5432"
)

cursor = conn.cursor()
def add_medicine():
    m_name = input("Emter medicine name:")
    try:
        price = int(input("Enter price:"))
    except ValueError:
        print("Invalid Input!")
    try:
        stock = int(input("Enter stock:"))
    except ValueError:
        print("Invalid Input!")
    expiry_date = input("Enter expiry_date:")
    sup_id = int(input("Enetr supplier id:"))
    query= """
    INSERT INTO nmedicine(m_name, price, stock, expiry_date, sup_id)
    VALUES(%s, %s, %s, %s, %s)
    """

    cursor.execute(query, (m_name, price, stock, expiry_date, sup_id))
    conn.commit()
    print("Medicine added successfully")

def add_emp():
    emp_name = input("Add employee name:")
    emp_department = input("Add employee department:")
    query = """
    INSERT INTO nemployees(emp_name, emp_department)
    VALUES(%s, %s)
    """
    cursor.execute(query, (emp_name, emp_department))
    conn.commit()
    print("Employees added successfully")

def add_customers():
    c_name = input("Add customer name:")
    try:
        c_phone = int(input("Add customer phone:"))
    except ValueError:
        print("Invalid input!")
    c_address = input("Add customer address:")
    query = """
    INSERT INTO ncustomers(c_name, c_phone, c_address)
    VALUES(%s, %s, %s)
    """
    cursor.execute(query, (c_name, c_phone, c_address))
    conn.commit()
    print("Costumers details added successfully")

def show_medicine():
    cursor.execute("SELECT * FROM nmedicine")
    data = cursor.fetchall() 
    for d in data:
        print(d)
def update_medicine():
    try:
        m_id = int(input("Enter medicine id which you want to update:")) 
    except ValueError:
        print("Invalid input!")
    choice = input("What do you want to update (m_name, price, stock, all)")
    if choice.lower() == 'm_name':
        n_name = input("Enetr new name:")
        query = """
        UPDATE nmedicine
        SET m_name = %s
        WHERE m_id = %s;
        """
        cursor.execute(query, (n_name, m_id))
        conn.commit()
        print("Medicine name updated successfully!")

    elif choice.lower() == 'price':
        nprice = int(input("Enter new price:"))
        query = """
        UPDATE nmedicine
        SET price = %s
        WHERE m_id = %s;
        """
        cursor.execute(query, (nprice, m_id))
        conn.commit()
        print("Price updated successfully!")

    elif choice.lower() == 'stock':
        nstock = input("Enter new stock:")
        query = """
        UPDATE nmedicine
        SET stock = %s
        WHERE m_id = %s;
        """
        cursor.execute(query, (nstock, m_id))
        conn.commit()
        print("Stock updates successfully!")

    elif choice.lower() == 'all':
        nname = input("Enter new name:") 
        nprice = int(input("Enter new price:"))
        nstock = int(input("Enetr new stock:"))
        query = """
        UPDATE nmedicine
        SET m_name = %s,
            price = %s,
            stock = %s
        WHERE m_id = %s;
        """
        cursor.execute(query, (nname, nprice, nstock, m_id))
        conn.commit()
        print("All updated successfully!")

def delete_medicine():
    m_id = input("Enter medicine id of the medicine you want to delete:")
    query = """
    DELETE FROM nmedicine
    WHERE m_id = %s;
    """
    cursor.execute(query, (m_id,))
    conn.commit()
    print("Deleted successfully!")

def make_sales():
        sale_id = int(input("Enter sale id:"))
        m_id = int(input("Enter medicine id:"))
        quantity = int(input("Enetr quantity:"))
        selling_price = int(input("Enter selling price:"))
        query = """
        INSERT INTO nsale_item(sale_id, m_id, quantity, selling_price)
        VALUES(%s, %s, %s, %s)
        """
        cursor.execute(query, (sale_id, m_id, quantity, selling_price))
        conn.commit()
        print("Sales added successfully!")

def report():
    print("Which report do you want?")  
    print("1) Total sales")
    print("2)Sales per customer")
    print("3)Sales per employee")
    print("4)Best selling medicine")
    print("5)Low stock medicine")
    print("6)Medicine expiring within 4 years")
    print("7)Total purchases")
    choice = int(input("choose one:"))
    if choice == 1:
        query = """
        SELECT SUM(quantity * selling_price) AS total_sales FROM nsale_item
        """
        cursor.execute(query)
        data = cursor.fetchone()
        print(f"Total sales = Rs. {data[0]}")
    elif choice == 2:
        query = """
        SELECT c.c_name, SUM(si.quantity * si.selling_price) AS total FROM nsale_item si 
        JOIN nsales s ON si.sale_id = s.sale_id
        JOIN ncustomers c ON s.c_id = c.c_id
        GROUP BY c.c_name
        ORDER BY SUM(si.quantity * si.selling_price) DESC;
        """
        cursor.execute(query)
        data = cursor.fetchall()
        for customer, total in data:
            print(f"{customer:<20} Rs.{total}")
    elif choice == 3:
        query = """
        SELECT e.emp_name, SUM(si.quantity * si.selling_price) FROM nsale_item si
        JOIN nsales s ON si.sale_id = s.sale_id
        JOIN nemployees e ON s.emp_id = e.emp_id
        GROUP BY e.emp_name
        ORDER BY SUM(si.quantity * si.selling_price) DESC;
        """
        cursor.execute(query)
        data = cursor.fetchall()
        for name, total in data:
            print(f"{name:<20} Rs.{total}")
    elif choice == 4:
        query = """
        SELECT m.m_name, SUM(si.quantity) FROM nsale_item si
        JOIN nmedicine m  ON si.m_id = m.m_id
        GROUP BY m.m_name
        ORDER BY SUM(si.quantity) DESC
        LIMIT 1;
        """
        cursor.execute(query)
        data = cursor.fetchall()
        for name, quantity in data:
            print(f"{name:<20} total sold={quantity}")
    elif choice == 5:
        query = """
        SELECT m_name, stock FROM nmedicine
        WHERE stock <= 50  ;
        """
        cursor.execute(query)
        data = cursor.fetchall()
        for name, stock in data:
            print(f"{name:<20} medicine left = {stock}")
    elif choice == 6:
        query = """
        SELECT m_name, expiry_date FROM nmedicine
        WHERE expiry_date BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '4 years';
        """ 
        cursor.execute(query)
        data = cursor.fetchall()
        for name, date in data:
            print(f"{name:<20} {date}")
    elif choice == 7:
        query = """
        SELECT SUM(quantity * cost_price) AS total FROM npurchase_item
        """
        cursor.execute(query)
        data = cursor.fetchone()
        print(f"Total purchase made = {data[0]}")


while True:
    print("1)Add medicine")
    print("2)Update medicine")
    print("3)Delete medicine")
    print("4)Show medicine")
    print("5)Add customers")
    print("6)Add employees")
    print("7)Make sales")
    print("8)Show report")
    print("9)Exit")
    try:
        choose = int(input("Choose what to do:"))
    except ValueError:
        print("Choose one or enter number!")
    if choose == 1:
        add_medicine()
    elif choose == 2:
        update_medicine()
    elif choose == 3:
        delete_medicine()
    elif choose == 4:
        show_medicine()
    elif choose == 5:
        add_customers()
    elif choose == 6:
        add_emp()
    elif choose == 7:
        make_sales()
    elif choose == 8:
        report()
    elif choose == 9:
        break                                
conn.close()