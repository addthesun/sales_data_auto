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
CREATE TABLE IF NOT EXISTS modifiers (
    mod_line_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id TEXT,
    mod_item_name TEXT,
    mod_name TEXT,
    mod_list_name TEXT,
    mod_net_quantity REAL,
    mod_net_sales REAL
);
"""

cur.executescript(schema)

today = datetime.utcnow().date()
weekday = today.weekday()

this_sunday = today - timedelta(days=weekday + 1 if weekday != 6 else 0)
start_sunday = this_sunday - timedelta(days=7)
end_saturday = this_sunday - timedelta(days=1)

SQUARE_ACCESS_TOKEN = os.getenv('SQUARE_ACCESS_TOKEN')

url = 'https://connect.squareup.com/reporting/v1/load'

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Content-Type": "application/json"
}

current = start_sunday

while current <= end_saturday:
    day = current.isoformat()

    query = {
        "measures": [
            "ModifierSales.net_quantity",
            "ModifierSales.net_sales"
        ],
        "dimensions": [
            "ModifierSales.order_id",
            "ModifierSales.modifier_name",
            "ModifierSales.modifier_list_name",
            "ModifierSales.item_name"
        ],
        "timeDimensions": [
            {
                "dimension": "ModifierSales.local_date",
                "dateRange": [str(day), str(day)]
            }
        ]
    }

    response = requests.post(url, headers=headers, json={"query": query})
    data = response.json()

    print(day)  # or store results somewhere

    current += timedelta(days=1)

    for row in data.get("data", []):

        print("INSERTING:", row)

        cur.execute("""
        INSERT OR IGNORE INTO modifiers (
            order_id,
            mod_item_name,
            mod_name,
            mod_list_name,
            mod_net_quantity,
            mod_net_sales
        )
        VALUES (?, ?, ?, ?, ?, ?)
        """, (
            row.get("ModifierSales.order_id"),
            row.get("ModifierSales.item_name"),
            row.get("ModifierSales.modifier_name"),
            row.get("ModifierSales.modifier_list_name"),
            row.get("ModifierSales.net_quantity"),
            row.get("ModifierSales.net_sales")
        ))

conn.commit()
conn.close()

print("DONE")
