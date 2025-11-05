import customtkinter as ctk
from src.general.myqsl_config_window import mySQL_config_window

class Menu(ctk.CTk):
    def __init__(self):
        super().__init__()
        self.title("Dashboard Example")
        self.geometry("800x500")

        # Configure grid for layout: 3 rows (top bar + content), 2 columns (sidebar + main)
        self.grid_rowconfigure(1, weight=1)
        self.grid_columnconfigure(1, weight=1)

        # === TOP BAR ===
        top_bar = ctk.CTkFrame(self, fg_color="#2b2b2b", height=50)
        top_bar.grid(row=0, column=0, columnspan=2, sticky="nsew")
        top_bar.grid_columnconfigure(0, weight=1)
        ctk.CTkButton(top_bar, text="MySQL Config", command=self.open_mySQL_config).pack(side="right", padx=10, pady=8)

        # === LEFT SIDEBAR ===
        sidebar = ctk.CTkFrame(self, fg_color="#1f1f1f", width=160)
        sidebar.grid(row=1, column=0, sticky="nsew")
        sidebar.grid_propagate(False)

        # Sidebar buttons
        ctk.CTkButton(sidebar, text="Dashboard", command=lambda: self.show_screen(DashboardScreen)).pack(pady=10)
        ctk.CTkButton(sidebar, text="Analytics", command=lambda: self.show_screen(AnalyticsScreen)).pack(pady=10)
        ctk.CTkButton(sidebar, text="Settings", command=lambda: self.show_screen(SettingsScreen)).pack(pady=10)
        ctk.CTkButton(sidebar, text="About", command=lambda: self.show_screen(AboutScreen)).pack(pady=10)

        # === MAIN CONTENT AREA ===
        self.content = ctk.CTkFrame(self, fg_color="#242424")
        self.content.grid(row=1, column=1, sticky="nsew")
        self.current_screen = None
        self.show_screen(DashboardScreen)

    # ------------------ Change main content ------------------
    def show_screen(self, screen_class):
        if self.current_screen is not None:
            self.current_screen.destroy()

        self.current_screen = screen_class(self.content)
        self.current_screen.pack(fill="both", expand=True)

    # ------------------ Example config window ------------------
    def open_mySQL_config(self):
        mySQL_config_window(self)


# ------------------ Example Screens ------------------
class DashboardScreen(ctk.CTkFrame):
    def __init__(self, master):
        super().__init__(master)
        ctk.CTkLabel(self, text="Dashboard Screen", font=("Arial", 18)).pack(pady=50)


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


# ------------------ Run ------------------
if __name__ == "__main__":
    app = Menu()
    app.mainloop()
