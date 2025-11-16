import customtkinter as ctk
from src.general.myqsl_config_window import mySQL_config_window
from src.mySQL_setup.mysql_connect import MySQLHandler
from mysql.connector import errors
from src.book.add_book import add_book_screen
from src.delivery_desk.add_delivery_desk import DeliveryDeskScreen
from src.ticket.add_ticket import NewTicket

COLOR_BACKGROUND = "#1D2A1F"
COLOR_TEXT_LIGHT = "#F0CBAD"
COLOR_TEXT_ACCENT = "#986770"
COLOR_WIDGET_BG = "#411220"
COLOR_ACCENT_GREEN = "#324C47"
COLOR_HOVER = "#906642"
STATUS_RED = "#8F5e5f"
STATUS_GREEN = "#43473e"


class Menu(ctk.CTk):
    def __init__(self, mysql_handler: MySQLHandler):
        super().__init__()
        self.sql = mysql_handler
        self.title("Dashboard Example")
        self.geometry("850x550")
        self.configure(fg_color=COLOR_BACKGROUND)#Set the background color for the main window

        # Configure grid for layout: 3 rows (top bar + content), 2 columns (sidebar + main)
        self.grid_rowconfigure(1, weight=1)
        self.grid_columnconfigure(1, weight=1)

        top_bar = ctk.CTkFrame(self, fg_color=COLOR_WIDGET_BG, height=50)
        top_bar.grid(row=0, column=0, columnspan=2, sticky="nsew")
        top_bar.grid_columnconfigure(0, weight=1)

        ctk.CTkButton(
            top_bar, text="MySQL Config", command=self.open_mySQL_config, width=50,
            fg_color=COLOR_ACCENT_GREEN,
            text_color=COLOR_TEXT_LIGHT,
            hover_color=COLOR_HOVER
        ).pack(side="right", padx=10, pady=8)

        ctk.CTkButton(
            top_bar, text="Connect", command=self.connect_to_mySQL_server, width=50,
            fg_color=COLOR_ACCENT_GREEN,
            text_color=COLOR_TEXT_LIGHT,
            hover_color=COLOR_HOVER
        ).pack(side="left", padx=10, pady=8)

        ctk.CTkLabel(
            top_bar, text="Connection status: ", font=("Classic Serif:", 12),
            text_color=COLOR_TEXT_ACCENT  # !
        ).pack(side="left")

        self.connection_status_txt = ctk.CTkLabel(top_bar, text="Disconnected", font=("Classic Serif:", 12),
                                                  text_color=STATUS_RED)
        if not self.connect_to_mySQL_server():
            self.connection_status_txt.configure(text=f"Disconnected", text_color=STATUS_RED)  # !
        self.connection_status_txt.pack(side="left")

        sidebar = ctk.CTkFrame(self, fg_color=COLOR_WIDGET_BG, width=160)
        sidebar.grid(row=1, column=0, sticky="nsew")
        sidebar.grid_propagate(False)

        button_style = {#created style for buttons to prevent reiterative
            "fg_color": COLOR_ACCENT_GREEN,
            "text_color": COLOR_TEXT_LIGHT,
            "hover_color": COLOR_HOVER
        }

        ctk.CTkButton(
            sidebar,
            text="Add book",
            command=lambda: self.show_screen(lambda parent: add_book_screen(parent, self.sql)),
            **button_style
        ).pack(pady=10, padx=10, fill="x")

        ctk.CTkButton(
            sidebar,
            text="Find book",
            command=lambda: self.show_screen(lambda parent: AnalyticsScreen(parent)),
            **button_style  # !
        ).pack(pady=10, padx=10, fill="x")

        ctk.CTkButton(
            sidebar,
            text="Settings",
            command=lambda: self.show_screen(lambda parent: SettingsScreen(parent)),
            **button_style  # !
        ).pack(pady=10, padx=10, fill="x")

        ctk.CTkButton(
            sidebar,
            text="About",
            command=lambda: self.show_screen(lambda parent: AboutScreen(parent)),
            **button_style  # !
        ).pack(pady=10, padx=10, fill="x")

        ctk.CTkButton(
            sidebar,
            text="Open delivery desk",
            command=lambda: self.show_screen(lambda parent: DeliveryDeskScreen(parent, self.sql)),
            **button_style  # !
        ).pack(pady=10, padx=10, fill="x")

        ctk.CTkButton(
            sidebar,
            text="Tickets",
            command=lambda: self.show_screen(lambda parent: NewTicket(parent, self.sql)),
            **button_style  # !
        ).pack(pady=10, padx=10, fill="x")

        self.content = ctk.CTkFrame(self, fg_color=COLOR_BACKGROUND)
        self.content.grid(row=1, column=1, sticky="nsew")
        self.current_screen = None
        self.show_screen(lambda parent: add_book_screen(parent, self.sql))

    def show_screen(self, factory):
        if self.current_screen is not None:
            self.current_screen.destroy()
        self.current_screen = factory(self.content)
        self.current_screen.pack(fill="both", expand=True)

    def open_mySQL_config(self):
        config_win = mySQL_config_window(self)
        config_win.grab_set()

    def connect_to_mySQL_server(self) -> bool:
        try:
            self.sql.connect()
            self.connection_status_txt.configure(text=f"Connected", text_color=STATUS_GREEN)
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
            self.connection_status_txt.configure(text=f"{str(e)[14:-8]}", text_color=STATUS_RED)
            return False

class AnalyticsScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master, fg_color="transparent")
        ctk.CTkLabel(
            self, text="Analytics Screen", font=("Classic Serif:", 18),
            text_color=COLOR_TEXT_LIGHT
        ).pack(pady=50)


class SettingsScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master, fg_color="transparent")
        ctk.CTkLabel(
            self, text="Settings Screen", font=("Classic Serif:", 18),
            text_color=COLOR_TEXT_LIGHT
        ).pack(pady=50)


class AboutScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master, fg_color="transparent")
        ctk.CTkLabel(
            self, text="About Screen", font=("Classic Serif:", 18),
            text_color=COLOR_TEXT_LIGHT
        ).pack(pady=50)