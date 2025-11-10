from pathlib import Path
import json
import mysql.connector


# Клас що використовується для підключення та роботи з mySQL сервером
class MySQLHandler:
    # конструктор
    def __init__(self):
        root_path = Path(__file__).resolve().parents[2]
        config_path = root_path / "config.json"

        with open(config_path, "r", encoding="utf-8") as f:
            config = json.load(f)["mysql"]

        self.conn = None
        self.cursor = None
        self.root_path = root_path

    # дестрактор
    def __del__(self):
        self.close()

    def connect(self):
        root_path = Path(__file__).resolve().parents[2]
        config_path = root_path / "config.json"

        with open(config_path, "r", encoding="utf-8") as f:
            config = json.load(f)["mysql"]

        config = {k: str(v) for k, v in config.items()}
        self.conn = mysql.connector.connect(**config)
        self.cursor = self.conn.cursor()
        self.root_path = root_path
        print("✅ Connected to MySQL!")

    # відновлення даних використовуючи дамп
    def restore_mysql_data(self) -> None:
        sql_path = self.root_path / "sql_dumps" / "schema.sql"
        with open(sql_path, "r", encoding="utf-8") as f:
            sql_script = f.read()

        for statement in sql_script.split(';'):
            if statement.strip():
                self.cursor.execute(statement)

        self.conn.commit()
        print("✅ SQL script executed successfully.")
        

    # закриття з'єднання з mySQL сервером
    def close(self):
        self.cursor.close()
        self.conn.close()
        print("🔒 Connection closed.")
