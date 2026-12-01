import requests
from dotenv import load_dotenv
import os
import json
from datetime import datetime, timedelta
import sqlite3

today = datetime.utcnow().date()
weekday = today.weekday()

this_sunday = today - timedelta(days=weekday + 1 if weekday != 7 else 0)
start_sunday = this_sunday - timedelta(days=7)
end_saturday = this_sunday - timedelta(days=0)

start = start_sunday.isoformat()
end = end_saturday.isoformat()

load_dotenv(override=True)
SQUARE_ACCESS_TOKEN = os.getenv('SQUARE_ACCESS_TOKEN')

invoice_url = (f"https://connect.squareup.com/v2/invoices?location_id={os.getenv('LOCATION_ID')}")

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Square-Version": "2026-01-22",
    "Content-Type": "application/json"
}

invoice_response = requests.get(
    invoice_url,
    headers=headers
)

invoice_data = invoice_response.json()

from datetime import datetime, timezone

start_dt = datetime.fromisoformat(start).replace(tzinfo=timezone.utc)
end_dt = (
    datetime.fromisoformat(end)
    .replace(tzinfo=timezone.utc)
    + timedelta(days=1)
)

DB_PATH = os.path.abspath("database/coffee.db")
conn = sqlite3.connect(DB_PATH)
cur = conn.cursor()

location_id = os.getenv("LOCATION_ID")
cursor = None
page = 1

while True:

    print(f"\n========== PAGE {page} ==========")

    params = {
        "location_id": location_id
    }

    if cursor:
        params["cursor"] = cursor

    invoice_response = requests.get(
        "https://connect.squareup.com/v2/invoices",
        headers=headers,
        params=params
    )

    invoice_response.raise_for_status()
    invoice_data = invoice_response.json()

    print("Invoices returned:", len(invoice_data.get("invoices", [])))
    invoice_count=0

    for inv in invoice_data.get("invoices", []):

        invoice_count += 1

        created_at_raw = inv.get("created_at")
        if not created_at_raw:
            continue

        created_at = datetime.fromisoformat(
            created_at_raw.replace("Z", "+00:00")
        )

        if not (start_dt <= created_at <= end_dt):
            continue

        invoice_id = inv.get("id")
        order_id = inv.get("order_id")

        if not order_id:
            continue

        order_url = f"https://connect.squareup.com/v2/orders/{order_id}"

        order_response = requests.get(
            order_url,
            headers=headers
        )

        order_response.raise_for_status()
        order_data = order_response.json()

        order = order_data.get("order", {})

        for item in order.get("line_items", []):

            cur.execute("""
                INSERT OR IGNORE INTO whsl_line_items (
                    whsl_uid,
                    order_id,
                    whsl_inv_id,
                    whsl_inv_date,
                    whsl_item_name,
                    whsl_item_variation_name,
                    whsl_item_quantity,
                    whsl_item_base_price
                )
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                item.get("uid"),
                order_id,
                invoice_id,
                created_at_raw,
                item.get("name"),
                item.get("variation_name"),
                float(item.get("quantity", 0)),
                item.get("base_price_money", {}).get("amount", 0) / 100
            ))

    # Get the next page
    print(f"Processed {invoice_count} invoices on page {page}")
    cursor = invoice_data.get("cursor")

    # Stop if there are no more pages
    if not cursor:
        break
    page += 1

conn.commit()
conn.close()

print("DONE")
