import requests
from dotenv import load_dotenv
import os
import json
from datetime import datetime, timedelta
import sqlite3

load_dotenv(override=True)

DB_PATH = os.path.abspath("database/coffee.db")
conn = sqlite3.connect(DB_PATH)
cur = conn.cursor()

schema = """
CREATE TABLE IF NOT EXISTS orders (
    order_id TEXT PRIMARY KEY,
    order_date TEXT,
    order_location TEXT
);

CREATE TABLE IF NOT EXISTS item_sales (
    item_line_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id TEXT,
    item_name TEXT,
    item_variation_name TEXT,
    item_category_name TEXT,
    item_net_quantity REAL,
    item_net_sales REAL
);
"""

cur.executescript(schema)

today = datetime.utcnow().date()
weekday = today.weekday()

this_sunday = today - timedelta(days=weekday + 1 if weekday != 6 else 0)
start_sunday = this_sunday - timedelta(days=7)
end_saturday = this_sunday - timedelta(days=1)

start = start_sunday.isoformat()
end = end_saturday.isoformat()

SQUARE_ACCESS_TOKEN = os.getenv('SQUARE_ACCESS_TOKEN')

url = 'https://connect.squareup.com/reporting/v1/load'

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Content-Type": "application/json"
}

query = {
    "measures": [
        "ItemSales.net_quantity",
        "ItemSales.item_net_sales"
    ],
    "dimensions": [
        "ItemSales.order_id",
        "ItemSales.category_name",
        "ItemSales.item_name",
        "ItemSales.location_name",
        "ItemSales.item_variation_name",
        "ItemSales.transacted_at"
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.transacted_at",
            "dateRange": [start, end]
        }
    ]
}

response = requests.post(url, headers=headers, json={"query": query})
data = response.json()

print("STATUS:", response.status_code)
print(json.dumps(data, indent=2))

for row in data.get("data", []):

    print("INSERTING:", row)

    order_id = row.get("ItemSales.order_id")

    cur.execute("""
    INSERT OR IGNORE INTO orders (
        order_id,
        order_date,
        order_location
    )
    VALUES (?, ?, ?)
    """, (
        order_id,
        row.get("ItemSales.transacted_at"),
        row.get("ItemSales.location_name")
    ))

    cur.execute("""
    INSERT OR IGNORE INTO item_sales (
        order_id,
        item_name,
        item_variation_name,
        item_category_name,
        item_net_quantity,
        item_net_sales
    )
    VALUES (?, ?, ?, ?, ?, ?)
    """, (
        order_id,
        row.get("ItemSales.item_name"),
        row.get("ItemSales.item_variation_name"),
        row.get("ItemSales.category_name"),
        row.get("ItemSales.net_quantity"),
        row.get("ItemSales.item_net_sales")
    ))

conn.commit()
conn.close()

print("DONE")