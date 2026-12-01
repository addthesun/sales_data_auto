import sqlite3
import requests
import os
from google.oauth2 import service_account
from google.auth.transport.requests import Request
from dotenv import load_dotenv

load_dotenv(override=True)
# =========================
# CONFIG
# =========================
SPREADSHEET_ID = os.getenv("SPREADSHEET_ID2")
SHEET_NAME = "SQL_PW"
RANGE1 = f"{SHEET_NAME}!A1"
RANGE2 = f"{SHEET_NAME}!A4"

DB_FILE = "database/coffee.db"
with open("database/pw1.sql", "r") as f:
    TABLE_QUERY1 = f.read()

SCOPES = ["https://www.googleapis.com/auth/spreadsheets"]

# =========================
# AUTH
# =========================
creds = service_account.Credentials.from_service_account_file(
    "pars-497618-6c90802e0c3a.json",
    scopes=SCOPES
)

creds.refresh(Request())

headers = {
    "Authorization": f"Bearer {creds.token}",
    "Content-Type": "application/json"
}

# =========================
# STEP 1: CLEAR SHEET
# =========================
clear_url = (
    f"https://sheets.googleapis.com/v4/spreadsheets/"
    f"{SPREADSHEET_ID}/values/{SHEET_NAME}!A:Z:clear"
)

clear_res = requests.post(clear_url, headers=headers)

print("Clear status:", clear_res.status_code)

# =========================
# STEP 2: GET SQLITE DATA
# =========================
conn = sqlite3.connect(DB_FILE)
cur = conn.cursor()

cur.execute(TABLE_QUERY1)

rows = cur.fetchall()
headers_row = [desc[0] for desc in cur.description]
data = [headers_row] + rows
conn.close()

# =========================
# STEP 3: WRITE TO SHEETS
# =========================
write_url = (
    f"https://sheets.googleapis.com/v4/spreadsheets/"
    f"{SPREADSHEET_ID}/values/{RANGE1}?valueInputOption=RAW"
)

payload = {
    "range": RANGE1,
    "majorDimension": "ROWS",
    "values": data
}

write_res = requests.put(write_url, headers=headers, json=payload)

print("Write status:", write_res.status_code)
print(write_res.text)

DB_FILE = "database/coffee.db"
with open("database/pw2.sql", "r") as f:
    TABLE_QUERY2 = f.read()

SCOPES = ["https://www.googleapis.com/auth/spreadsheets"]

# =========================
# AUTH
# =========================
creds = service_account.Credentials.from_service_account_file(
    "pars-497618-6c90802e0c3a.json",
    scopes=SCOPES
)

creds.refresh(Request())

headers = {
    "Authorization": f"Bearer {creds.token}",
    "Content-Type": "application/json"
}

# =========================
# STEP 2: GET SQLITE DATA
# =========================
conn = sqlite3.connect(DB_FILE)
cur = conn.cursor()

cur.execute(TABLE_QUERY2)

rows = cur.fetchall()
headers_row = [desc[0] for desc in cur.description]
data = [headers_row] + rows
conn.close()

# =========================
# STEP 3: WRITE TO SHEETS
# =========================
write_url = (
    f"https://sheets.googleapis.com/v4/spreadsheets/"
    f"{SPREADSHEET_ID}/values/{RANGE2}?valueInputOption=RAW"
)

payload = {
    "range": RANGE2,
    "majorDimension": "ROWS",
    "values": data
}

write_res = requests.put(write_url, headers=headers, json=payload)

print("Write status:", write_res.status_code)
print(write_res.text)