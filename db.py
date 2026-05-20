import pandas as pd
from sqlalchemy import create_engine
import mysql.connector

#Step 1: Path to your Excel file
excel_path = r'C:\DA\labmentix\retail\cleaned_data.xlsx'  # update with your actual path

#Step 2: Connect to MySQL
engine = create_engine("mysql+mysqlconnector://root:Divyanayana%4031@localhost/retail_sales")

#Step 3: Define your sheet names
sheet_names = [
    'brands',
    'categories',
    'customers',
    'order_items',
    'orders',
    'products',
    'staffs',
    'stocks',
    'stores'
]

# Step 4: Import each sheet into MySQL 
for sheet_name in sheet_names:
    df = pd.read_excel(excel_path, sheet_name=sheet_name)
    table_name = sheet_name.strip().lower().replace(" ", "_")  # SQL-safe table name
    
    df.to_sql(name=table_name, con=engine, if_exists='replace', index=False)
    print(f"Imported sheet '{sheet_name}' into MySQL table '{table_name}'")

print("All sheets imported successfully into MySQL database!")

# ===== Step 5: Verify import =====
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Divyanayana@31",
    database="retail_sales"
)
cursor = connection.cursor()
cursor.execute("SHOW TABLES;")
tables = cursor.fetchall()

print("\nTables now in database:")
for t in tables:
    print("-", t[0])

connection.close()
