import requests
from dotenv import load_dotenv
import os
import json
from datetime import datetime, timedelta

today = datetime.utcnow().date()

# Python: Monday=0 ... Sunday=6
weekday = today.weekday()

# This week's Sunday
this_sunday = today - timedelta(days=weekday + 1 if weekday != 6 else 0)

# Go back 2 full weeks
start_sunday = this_sunday - timedelta(days=7)

# End at Saturday BEFORE this week
end_saturday = this_sunday - timedelta(days=1)

start = start_sunday.isoformat()
end = end_saturday.isoformat()

load_dotenv(override=True)

SQUARE_ACCESS_TOKEN = os.getenv('SQUARE_ACCESS_TOKEN')

url='https://connect.squareup.com/reporting/v1/load'

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Content-Type": "application/json"
}

#Whole Bean Coffee sales by location and item variation for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.category_name",
        "ItemSales.item_name",
        "ItemSales.location_name",
        "ItemSales.item_variation_name",
    ],
    "filters": [
        {
            "member": "ItemSales.category_name",
            "operator": "equals",
            "values": ["Whole Bean Coffee"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Latte, Featured, and Seasonal sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.category_name",
        "ItemSales.location_name",
    ],
    "filters": [
        {
            "member": "ItemSales.category_name",
            "operator": "equals",
            "values": ["Latte", "Featured", "Seasonals"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Traditional Drinks sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.category_name",
        "ItemSales.location_name",
    ],
    "filters": [
        {
            "member": "ItemSales.category_name",
            "operator": "equals",
            "values": ["Traditional Drinks"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Daily Brew, Red Eye, and Traveler sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.location_name",
        "ItemSales.item_name"
    ],
    "filters": [
        {
            "member": "ItemSales.item_name",
            "operator": "equals",
            "values": ["Daily Brew", "Red Eye", "Traveler"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Cold Brew sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.location_name",
        "ItemSales.item_name"
    ],
    "filters": [
        {
            "member": "ItemSales.item_name",
            "operator": "equals",
            "values": ["Cold Brew"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Morning Glory sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.location_name",
        "ItemSales.item_name"
    ],
    "filters": [
        {
            "member": "ItemSales.item_name",
            "operator": "equals",
            "values": ["Morning Glory"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

# Cold Brew Concentrate sales by location for the last full week
query = {
    "measures": [
        "ItemSales.net_quantity"
    ],
    "dimensions": [
        "ItemSales.location_name",
        "ItemSales.item_name"
    ],
    "filters": [
        {
            "member": "ItemSales.item_name",
            "operator": "equals",
            "values": ["Cold Brew Concentrate (32 oz)"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ItemSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))

query = {
    "measures": [
        "ModifierSales.net_quantity"
    ],
    "dimensions": [
        "ModifierSales.location_name",
        "ModifierSales.modifier_name"
    ],
    "filters": [
        {
            "member": "ModifierSales.modifier_list_name",
            "operator": "equals",
            "values": ["Additions Mods", "Espresso Mods"]
        }
    ],
    "timeDimensions": [
        {
            "dimension": "ModifierSales.local_date",
            "dateRange": [start, end]
        }
    ]
}

report = requests.post(
    url,
    headers=headers,
    json={"query": query}
)

print(json.dumps(report.json(), indent=2))