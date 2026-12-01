import requests
import os
import json 
from dotenv import load_dotenv
from datetime import datetime, timezone, timedelta
import sqlite3

today = datetime.now(timezone.utc).date()
weekday = today.weekday()

this_sunday = today - timedelta(days=weekday + 1 if weekday != 6 else 0)

start_sunday = this_sunday - timedelta(days=14)
end_sunday = this_sunday

start_dt = datetime.combine(start_sunday, datetime.min.time(), tzinfo=timezone.utc)
end_dt = datetime.combine(end_sunday, datetime.max.time(), tzinfo=timezone.utc)

load_dotenv(override=True)

TOKEN = os.getenv("SQUARESPACE_ACCESS_TOKEN")

headers = {
    "Authorization": f"Bearer {TOKEN}",
    "Content-Type": "application/json"
}

all_orders = []

url = "https://api.squarespace.com/1.0/commerce/orders"

params = {
    "modifiedAfter": start_dt.isoformat(),
    "modifiedBefore": end_dt.isoformat()
}

while url:
    response = requests.get(url, headers=headers, params=params)
    response.raise_for_status()
    data = response.json()

    orders = data.get("result", [])
    all_orders.extend(orders)

    print(f"Fetched {len(orders)} | Total {len(all_orders)}")

    pagination = data.get("pagination", {})

    next_url = pagination.get("nextPageUrl")

    if not next_url:
        break

    # 🔥 IMPORTANT: after first request, NEVER reuse params
    url = next_url
    params = None

print("FINAL TOTAL:", len(all_orders))

DB_PATH = os.path.abspath("database/coffee.db")
conn = sqlite3.connect(DB_PATH)
cur = conn.cursor()

schema = """
CREATE TABLE IF NOT EXISTS online_orders (
    online_line_id TEXT PRIMARY KEY,
    order_id TEXT,
    online_item_name TEXT,
    online_item_quantity TEXT,
    online_item_var1 TEXT,
    online_item_var2 TEXT,
    online_item_var3 TEXT,
    online_item_unit_price REAL
);
"""
cur.executescript(schema)

for row in all_orders:

    print("INSERTING:", row.get("id"))

    cur.execute("""
    INSERT OR IGNORE INTO orders (
        order_id,
        order_date,
        order_location
    )
    VALUES (?, ?, ?)
    """, (
        row.get("id"),
        row.get("createdOn"),
        row.get("channel")
    ))

    for item in row.get("lineItems", []):

        variant_options_raw = item.get("variantOptions", []) or []

        variant_values = [
            v.get("value") if isinstance(v, dict) else None
            for v in variant_options_raw
        ]

        variant_values += [None, None, None]
        variant_values = variant_values[:3]

        unit_price = float(item.get("unitPricePaid", {}).get("value", 0))

        cur.execute("""
        INSERT OR IGNORE INTO online_orders (
            online_line_id,
            order_id,
            online_item_name,
            online_item_quantity,
            online_item_var1,
            online_item_var2,
            online_item_var3,
            online_item_unit_price
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            item.get("id"),
            row.get("id"),
            item.get("productName"),
            float(item.get("quantity", 0)),
            variant_values[0],
            variant_values[1],
            variant_values[2],
            unit_price
        ))

conn.commit()
conn.close()

print("DONE")

