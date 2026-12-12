import mysql.connector

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Guitarjake15!",
    database="outland_adventures"
)

cursor = db.cursor()

tables = [
    "Customers",
    "Roles",
    "Address",
    "Locations",
    "Categories",
    "Employees",
    "Trips",
    "Bookings",
    "Equipment",
    "Equipment_Rentals",
    "Equipment_Sales"
]

for table in tables:
    print("\n" + "=" * 50)
    print(table.upper())
    print("=" * 50)

    cursor.execute(f"SELECT * FROM {table}")

    rows = cursor.fetchall()

    for row in rows:
        print(row)

cursor.close()
db.close()