from mysql.connector import errors
import customtkinter as ctk
from src.mySQL_setup.mysql_connect import MySQLHandler

class add_book_screen(ctk.CTkFrame):
    def __init__(self, master, mysql_handler: MySQLHandler):
        super().__init__(master)
        ctk.CTkLabel(self, text="Create a book.", font=("Arial", 18)).pack(pady=50)
        self.sql = mysql_handler