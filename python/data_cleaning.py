import pandas as pd
from sqlalchemy import create_engine
import os
import glob

# -------------------------------
# CONFIGURATION
# -------------------------------

# Database connection
DB_USER = "postgres"
DB_PASSWORD = "%40kinash047"
DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "pagila"

# Folders
SQL_FOLDER = "../sql"
DATA_FOLDER = "../data"

# -------------------------------
# CREATE DATA FOLDER IF MISSING
# -------------------------------
os.makedirs(DATA_FOLDER, exist_ok=True)

# -------------------------------
# CONNECT TO DATABASE
# -------------------------------
try:
    engine = create_engine(
        f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    )
    connection = engine.connect()
    print("✅ Successfully connected to PostgreSQL database.")
except Exception as e:
    print("❌ Could not connect to database. Check credentials.")
    print(e)
    exit(1)

# -------------------------------
# SQL FILES PATH
# -------------------------------

# Use absolute path and raw string for Windows
SQL_FOLDER = r"C:\Users\Joseph Kinama\Desktop\dvd-rental-analytics-project\sql"
DATA_FOLDER = r"C:\Users\Joseph Kinama\Desktop\dvd-rental-analytics-project\data"

# Ensure data folder exists
os.makedirs(DATA_FOLDER, exist_ok=True)

# Find all SQL files
sql_files = glob.glob(os.path.join(SQL_FOLDER, "*.sql"))

if not sql_files:
    print(f"❌ No SQL files found in {SQL_FOLDER}")
    exit(1)

# Loop through all SQL files
for i, sql_file in enumerate(sql_files, start=1):
    try:
        with open(sql_file, "r") as f:
            query = f.read()

        if not query.strip():
            print(f"⚠ Skipping empty file: {sql_file}")
            continue

        # Execute query (your existing engine setup)
        df = pd.read_sql(query, engine)

        # Save CSV
        base_name = os.path.basename(sql_file).replace(".sql", "")
        csv_file = os.path.join(DATA_FOLDER, f"{i}_{base_name}.csv")
        df.to_csv(csv_file, index=False)

        print(f"✅ Saved CSV: {csv_file} ({len(df)} rows)")

    except Exception as e:
        print(f"❌ Error executing {sql_file}: {e}")