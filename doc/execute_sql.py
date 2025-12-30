import mysql.connector
import os

# Configuration
DB_HOST = 'localhost'
DB_USER = 'root'
DB_PASS = '123456'
DB_NAME = 'dbdacsan'

def execute_sql_file(file_path):
    try:
        # Connect to database
        conn = mysql.connector.connect(
            host=DB_HOST,
            user=DB_USER,
            password=DB_PASS,
            database=DB_NAME
        )
        cursor = conn.cursor()
        print(f"Connected to database successfully. Executing {file_path}...")

        # Read SQL file
        with open(file_path, 'r', encoding='utf-8') as f:
            sql_content = f.read()

        # Split by ; to handle multiple statements
        statements = sql_content.split(';')
        
        for statement in statements:
            if statement.strip():
                try:
                    cursor.execute(statement)
                except mysql.connector.Error as err:
                    print(f"Error executing statement: {statement[:50]}... -> {err}")

        conn.commit()
        print(f"Executed SQL from {file_path} successfully.")

    except mysql.connector.Error as err:
        print(f"Error: {err}")
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()
            print("Database connection closed.")

if __name__ == "__main__":
    execute_sql_file('dbdacsan.sql') # First restore full DB
    execute_sql_file('doc/insert_ratings.sql') # Then insert ratings
