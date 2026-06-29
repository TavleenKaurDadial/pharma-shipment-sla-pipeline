import sqlite3

connection=sqlite3.connect("../data/shipment.db")

cursor=connection.cursor()

cursor.execute(""" 
CREATE TABLE IF NOT EXISTS shipments(
    shipment_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    carrier_name TEXT NOT NULL,
    status TEXT NOT NULL
    CHECK(status IN('In Transit','Delivered','Cancelled')),
    shipped_date DATE NOT NULL,
    promised_delivery_date DATE NOT NULL,
    actual_delivery_date DATE NOT NULL
)
""")

connection.commit()
connection.close()
print("Database and shipments table created successfully!")