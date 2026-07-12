import json

with open("m_data.json","r") as file:
        m_data=json.load(file)

def add_medicine():
    if len(m_data) == 0:
        id = 1
    else:
        id = max(medicine["ID"] for medicine in m_data  )+1    

    name = input("Name?")
    try:
        price = int(input("Price?"))
    except ValueError:
        print("Invalid input!")
    try:    
        stock  = int(input("Quantity?"))
    except ValueError:
        print("Invalid input!")
    m_data.append({
        "ID" : id,
        "name" : name,
        "price" : price,
        "stock" : stock
    })

def update_medicine():
    id = int(input("Enter id:"))
    update_c = input("Which one to update?")
    if update_c.lower() == 'name':
        name = input("Enter new name:")
        for medicine in m_data:
            if medicine["ID"] == id :
                medicine["name"] = name
                break
        else:
            print("Name or id not found")        

    elif update_c.lower() == 'price':
        price = int(input("Enter new price:")) 
        for medicine in m_data:
            if medicine["ID"] == id:
                medicine["price"] = price
                break
        else:
            print("Price not found:")

    elif update_c.lower() == "stock":
        stock=int(input("Enter new stock:"))
        for medicine in m_data:
            if medicine["ID"] == id:
                medicine["stock"] = stock
                break
        else:
            print("Not found!")


def search_medicine():
    s_name = input("Search by name:")
    for medicine in m_data:
        if medicine["name"].lower() == s_name:
            print(medicine)
            break
    else :
        print("Not found!")

def remove_medicicne():
    r_data = input("Enter name of the data to remove ")
    for person in m_data:
        if person["name"].lower() == r_data:
            m_data.remove(person)
            print("Deleted successfully!")
            break
    else:
        print("Name not found!")


def view_all():
    for medicine in m_data:
        print(medicine)
while True:
    print("1) Add data")
    print("2) Update data")
    print("3) Search data")
    print("4) Remove data")
    print("5) View all medicine")
    print("6)Exit")

    choice=int(input("Choose one:"))
    if (choice == 1):
        add_medicine()


    elif choice == 2:
        update_medicine()
           

    elif choice == 3:
        search_medicine()

    elif choice == 4:
        remove_medicine()


    elif choice == 5:
        view_all()

    #shorted by name
    m_data.sort(key= lambda medicine:medicine["name"])

    #low stock warning
    for medicine in m_data:
        if medicine['stock'] <= 5:
            print("Low stock", medicine["name"])


    with open("m_data.json","w") as file:
        json.dump(m_data,file,indent=4)
    
    if choice == 6:
        break
    

