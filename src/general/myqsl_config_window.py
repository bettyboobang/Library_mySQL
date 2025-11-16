import customtkinter as ctk
import json
from pathlib import Path
COLOR_BACKGROUND = "#1D2A1F"# фон вікна
COLOR_TEXT_LIGHT = "#F0CBAD"#основний текст
COLOR_TEXT_ACCENT = "#986770"#заголовки полів
COLOR_WIDGET_BG = "#421220"#фон кнопок/полів
COLOR_ACCENT_GREEN = "#324C47"#кнопка Submit
COLOR_HOVER = "#906642"#для наведення


class mySQL_config_window(ctk.CTkToplevel):
    def __init__(self, master):
        super().__init__()
        self.title("mySQL connect info")
        self.geometry("520x320")
        self.resizable(False, False)
        self.transient(master)

        self.configure(fg_color=COLOR_BACKGROUND)#Колір фону вікна

        self.grid_columnconfigure(1, weight=1)

        self.fields = ["host", "user", "password", "database"]
        self.entries = {}

        ctk.CTkLabel(#Заголовок
            self,
            text="Enter values and press Submit",
            text_color=COLOR_TEXT_LIGHT
        ).grid(
            row=0, column=0, columnspan=2, padx=16, pady=(16, 8)
        )

        for i, key in enumerate(self.fields, start=1):
            ctk.CTkLabel(
                self,
                text=key.capitalize() + ":",
                text_color=COLOR_TEXT_ACCENT
            ).grid(
                row=i, column=0, sticky="e", padx=(16, 8), pady=6
            )
            e = ctk.CTkEntry( #Поля вводу
                self,
                placeholder_text=f"Type {key}…",
                fg_color=COLOR_WIDGET_BG,  #Фон поля
                border_color=COLOR_TEXT_ACCENT,  #Рамка
                text_color=COLOR_TEXT_LIGHT  #Текст що вводиться
            )
            e.grid(row=i, column=1, sticky="ew", padx=(0, 16), pady=6)
            self.entries[key] = e

        btn_row = ctk.CTkFrame(self, fg_color="transparent")#Прозора рамка для кнопок
        btn_row.grid(row=len(self.fields) + 1, column=0, columnspan=2, pady=(8, 16))

        ctk.CTkButton(#submit button
            btn_row,
            text="Submit",
            command=self.on_submit,
            fg_color=COLOR_ACCENT_GREEN,
            hover_color=COLOR_HOVER,  #rолір наведення
            text_color=COLOR_TEXT_LIGHT
        ).pack(side="left", padx=6)

        ctk.CTkButton(#clear button
            btn_row,
            text="Clear",
            command=self.on_clear,
            fg_color=COLOR_WIDGET_BG,
            hover_color=COLOR_HOVER,
            text_color=COLOR_TEXT_LIGHT
        ).pack(side="left", padx=6)

        self.bind("<Return>", lambda _e: self.on_submit())

    def on_clear(self):
        for e in self.entries.values():
            e.delete(0, "end")

    def _coerce(self, v: str):
        v = v.strip()
        if v == "":
            return v
        try:
            return int(v)
        except ValueError:
            try:
                return float(v)
            except ValueError:
                return v

    def on_submit(self):
        data_dict = {k: self._coerce(self.entries[k].get()) for k in self.fields}
        root_path = Path(__file__).resolve().parents[2]
        config_path = root_path / "config.json"
        with open(config_path, "r", encoding="utf-8") as f:
            config = json.load(f)
        config["mysql"].update(data_dict)
        with open(config_path, "w", encoding="utf-8") as f:
            json.dump(config, f, ensure_ascii=False, indent=2)
        self.destroy()