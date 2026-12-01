import requests
from dotenv import load_dotenv
import os
import json

load_dotenv(override=True)

SQUARE_ACCESS_TOKEN = os.getenv('SQUARE_ACCESS_TOKEN')
url='https://connect.squareup.com/reporting/v1/load'

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Content-Type": "application/json"
}

response = requests.get('https://connect.squareup.com/reporting/v1/meta', headers=headers)

data = response.json()
print(data)
print(SQUARE_ACCESS_TOKEN)
cubes = data.get("cubes", [])

for cube in cubes:
    print(cube.get("name"))

item_sales = None

for cube in data.get("cubes", []):
    if cube.get("name") == "ItemSales":
        item_sales = cube
        break

cube = item_sales  # from your filtered result

print("MEASURES")
print([m["name"] for m in cube.get("measures", [])])

print("\nDIMENSIONS")
print([d["name"] for d in cube.get("dimensions", [])])

import requests
from dotenv import load_dotenv
import os

load_dotenv(override=True)

SQUARE_ACCESS_TOKEN = os.getenv("SQUARE_ACCESS_TOKEN")

url = "https://connect.squareup.com/v2/locations"

headers = {
    "Authorization": f"Bearer {SQUARE_ACCESS_TOKEN}",
    "Square-Version": "2026-01-22",
    "Content-Type": "application/json"
}

response = requests.get(url, headers=headers)

print(json.dumps(response.json(), indent=2))