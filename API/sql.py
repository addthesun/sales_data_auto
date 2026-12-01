import sqlite3

DB_FILE = "database/coffee.db"
with open("database/clean.sql", "r") as f:
    QUERY = f.read()

conn = sqlite3.connect(DB_FILE)
cur = conn.cursor()

cur.executescript(QUERY)

conn.close()