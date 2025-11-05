import json
import mysql.connector
from pathlib import Path


def restore_mysql_data() -> None:
    root_path = Path(__file__).resolve().parents[2]
    config_path = root_path / "config.json"

    with open(config_path, "r", encoding="utf-8") as f:
        config = json.load(f)["mysql"]

    conn = mysql.connector.connect(**config)
    cursor = conn.cursor()
    print("Connected to MySQL!")

    with open("schema.sql", "r", encoding="utf-8") as f:
        sql_script = f.read()

    for statement in sql_script.split(';'):
        if statement.strip():
            cursor.execute(statement)

    conn.commit()
    cursor.close()
    conn.close()
