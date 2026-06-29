import sqlite3
import random
from datetime import datetime,timedelta

products = [
    "Lipitor",
    "Paxlovid",
    "Comirnaty",
    "Eliquis",
    "Prevnar 20",
    "Xeljanz",
    "Zithromax",
    "Diflucan"
]
carriers = [
    "DHL",
    "FedEx",
    "UPS",
    "Blue Dart"
]
carrier_delay_probability={
    "DHL":0.10,
    "FedEx":0.30,
    "UPS":0.05,
    "Blue Dart":0.20
}

shipments=[]
base_date=datetime(2026,6,1)

for shipment_id in range(1,101):
    product=random.choice(products)
    carrier=random.choice(carriers)
    shipped_date=base_date+timedelta(days=random.randint(0,29))
    promised_delivery=shipped_date+timedelta(days=random.randint(2,5))
    is_late=random.random() < carrier_delay_probability[carrier]
    if is_late:
        delay=random.randint(1,5)
    else:
        delay=0
    actual_delivery=promised_delivery+timedelta(days=delay)
    status="Delivered"
    shipments.append((
        shipment_id,
        product,
        carrier,
        status,
        shipped_date.strftime("%Y-%m-%d"),
        promised_delivery.strftime("%Y-%m-%d"),
        actual_delivery.strftime("%Y-%m-%d")
    ))

connection=sqlite3.connect("../data/shipment.db")
cursor=connection.cursor()

cursor.executemany(""" 
INSERT INTO shipments
VALUES (?, ?, ?, ?, ?, ?, ?)
""",shipments)

connection.commit()
connection.close()
print("100 shipment records inserted successfully")