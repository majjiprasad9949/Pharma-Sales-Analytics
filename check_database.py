import sqlite3
import pandas as pd

conn = sqlite3.connect("pharma_sales.db")

df = pd.read_sql_query(
    "SELECT * FROM sales_transactions LIMIT 10",
    conn
)

print(df)

conn.close()