import customtkinter as ctk
import json
from pathlib import Path

ctk.set_appearance_mode("system")
ctk.set_default_color_theme("blue")


def center_on_parent(win, parent, width=360, height=220):
    """Center `win` over `parent`."""
    parent.update_idletasks()
    x = parent.winfo_rootx() + (parent.winfo_width() - width) // 2
    y = parent.winfo_rooty() + (parent.winfo_height() - height) // 2
    win.geometry(f"{width}x{height}+{x}+{y}")


class mySQL_config_window(ctk.CTkToplevel):
    def __init__(self, master):
        super().__init__()
        self.title("mySQL connect info")
        self.geometry("520x320")
        self.resizable(False, False)
        # center_on_parent(self, master)
        self.transient(master)

        self.grid_columnconfigure(1, weight=1)

        # Your 4 fields (these become JSON keys)
        self.fields = ["host", "user", "password", "database"]
        self.entries = {}

        ctk.CTkLabel(self, text="Enter values and press Submit").grid(
            row=0, column=0, columnspan=2, padx=16, pady=(16, 8)
        )

        for i, key in enumerate(self.fields, start=1):
            ctk.CTkLabel(self, text=key.capitalize() + ":").grid(
                row=i, column=0, sticky="e", padx=(16, 8), pady=6
            )
            e = ctk.CTkEntry(self, placeholder_text=f"Type {key}…")
            e.grid(row=i, column=1, sticky="ew", padx=(0, 16), pady=6)
            self.entries[key] = e

        btn_row = ctk.CTkFrame(self, fg_color="transparent")
        btn_row.grid(row=len(self.fields) + 1, column=0, columnspan=2, pady=(8, 16))

        ctk.CTkButton(btn_row, text="Submit", command=self.on_submit).pack(side="left", padx=6)
        ctk.CTkButton(btn_row, text="Clear", command=self.on_clear).pack(side="left", padx=6)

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
