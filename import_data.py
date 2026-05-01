import pandas as pd
from sqlalchemy import create_engine, text
import os

# Connect WITHOUT specifying database first
engine = create_engine('mysql+pymysql://root:root123@127.0.0.1/')

# Create database
with engine.connect() as conn:
    conn.execute(text("CREATE DATABASE IF NOT EXISTS olist_ecommerce"))
    print("✅ Database created!")

# Now connect TO the database
engine = create_engine('mysql+pymysql://root:root123@127.0.0.1/olist_ecommerce')

# Folder where CSV files are
folder = r'C:\Users\shiva\OneDrive\Desktop\SQL\DATASET'

# All 9 CSV files
files = {
    'olist_orders_dataset.csv': 'orders',
    'olist_order_items_dataset.csv': 'order_items',
    'olist_order_payments_dataset.csv': 'order_payments',
    'olist_order_reviews_dataset.csv': 'order_reviews',
    'olist_customers_dataset.csv': 'customers',
    'olist_products_dataset.csv': 'products',
    'olist_sellers_dataset.csv': 'sellers',
    'olist_geolocation_dataset.csv': 'geolocation',
    'product_category_name_translation.csv': 'product_category_translation'
}

# Import each file
for filename, tablename in files.items():
    filepath = os.path.join(folder, filename)
    if os.path.exists(filepath):
        df = pd.read_csv(filepath)
        df.to_sql(tablename, engine, if_exists='replace', index=False)
        print(f"✅ {filename} → {tablename} ({len(df)} rows)")
    else:
        print(f"❌ Not found: {filename}")

print("\nAll done!")