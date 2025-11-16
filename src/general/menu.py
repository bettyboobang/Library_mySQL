import customtkinter as ctk
from src.general.myqsl_config_window import mySQL_config_window
from src.mySQL_setup.mysql_connect import MySQLHandler
from mysql.connector import errors
from src.book.add_book import add_book_screen
from src.delivery_desk.add_delivery_desk import DeliveryDeskScreen

class Menu(ctk.CTk):
    def __init__(self, mysql_handler: MySQLHandler):
        super().__init__()
        self.sql = mysql_handler
        self.title("Dashboard Example")
        self.geometry("850x550")

        # Configure grid for layout: 3 rows (top bar + content), 2 columns (sidebar + main)
        self.grid_rowconfigure(1, weight=1)
        self.grid_columnconfigure(1, weight=1)

        # === TOP BAR ===
        top_bar = ctk.CTkFrame(self, fg_color="#2b2b2b", height=50)
        top_bar.grid(row=0, column=0, columnspan=2, sticky="nsew")
        top_bar.grid_columnconfigure(0, weight=1)
        ctk.CTkButton(top_bar, text="MySQL Config", command=self.open_mySQL_config, width=50).pack(side="right", padx=10, pady=8)
        ctk.CTkButton(top_bar, text="Connect", command=self.connect_to_mySQL_server, width=50).pack(side="left", padx=10, pady=8)
        ctk.CTkLabel(top_bar, text="Connection status: ", font=("Arial", 12)).pack(side="left")
        self.connection_status_txt = ctk.CTkLabel(top_bar, text="Disconnected", font=("Arial", 12), text_color="red")

        if not self.connect_to_mySQL_server():
            self.connection_status_txt.configure(text=f"Disconnected", text_color="#ff0000")
        self.connection_status_txt.pack(side="left")

        # === LEFT SIDEBAR ===
        sidebar = ctk.CTkFrame(self, fg_color="#1f1f1f", width=160)
        sidebar.grid(row=1, column=0, sticky="nsew")
        sidebar.grid_propagate(False)

        # Sidebar buttons
        ctk.CTkButton(
            sidebar,
            text="Add book",
            command=lambda: self.show_screen(lambda parent: add_book_screen(parent, self.sql))
        ).pack(pady=10)

        ctk.CTkButton(
            sidebar,
            text="Find book",
            command=lambda: self.show_screen(lambda parent: AnalyticsScreen(parent))
        ).pack(pady=10)

        ctk.CTkButton(
            sidebar,
            text="Settings",
            command=lambda: self.show_screen(lambda parent: SettingsScreen(parent))
        ).pack(pady=10)

        ctk.CTkButton(
            sidebar,
            text="About",
            command=lambda: self.show_screen(lambda parent: AboutScreen(parent))
        ).pack(pady=10)

        ctk.CTkButton(
            sidebar,
            text="Open delivery desk",
            command=lambda: self.show_screen(lambda parent: DeliveryDeskScreen(parent, self.sql))
        ).pack(pady=10)

        # === MAIN CONTENT AREA ===
        self.content = ctk.CTkFrame(self, fg_color="#242424")
        self.content.grid(row=1, column=1, sticky="nsew")
        self.current_screen = None
        self.show_screen(lambda parent: add_book_screen(parent, self.sql))

    def show_screen(self, factory):
        if self.current_screen is not None:
            self.current_screen.destroy()
        self.current_screen = factory(self.content)
        self.current_screen.pack(fill="both", expand=True)

    def open_mySQL_config(self):
        mySQL_config_window(self)

    def connect_to_mySQL_server(self) -> bool:
        try:
            self.sql.connect()
            self.connection_status_txt.configure(text=f"Connected", text_color="#008f00")
            cur = self.sql.cursor
            cur.execute("Use `Library`")
            return True

        except (errors.InterfaceError,
                errors.DatabaseError,
                errors.OperationalError,
                errors.InternalError,
                errors.ProgrammingError,
                errors.PoolError,
                errors.Error) as e:
            self.connection_status_txt.configure(text=f"{str(e)[14:-8]}", text_color="#ff0000")
            return False

class AnalyticsScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master)
        ctk.CTkLabel(self, text="Analytics Screen", font=("Arial", 18)).pack(pady=50)


class SettingsScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master)
        ctk.CTkLabel(self, text="Settings Screen", font=("Arial", 18)).pack(pady=50)


class AboutScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master)
        ctk.CTkLabel(self, text="About Screen", font=("Arial", 18)).pack(pady=50)
