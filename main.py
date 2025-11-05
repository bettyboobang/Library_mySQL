# Головний файл проекту, тут має викликатися головна функція екзекутор та функції ініціалізації
from src.general.menu import Menu
from src.mySQL_setup.mysql_connect import MySQLHandler


if __name__ == "__main__":
    sql_handler = MySQLHandler()
    Menu(sql_handler).mainloop()
