# src/book/add_book.py
from datetime import datetime
from mysql.connector import errors
import customtkinter as ctk
from typing import Dict, List, Optional
from src.mySQL_setup.mysql_connect import MySQLHandler


class add_book_screen(ctk.CTkFrame):
    GENRE_COL_IN_BOOK = "genre"

    def __init__(self, master, mysql_handler: MySQLHandler):
        super().__init__(master)
        self.sql: MySQLHandler = mysql_handler
        self.cur = None

        self.genre_name_to_id: Dict[str, int] = {}
        self.author_id_to_var: Dict[int, ctk.BooleanVar] = {}

        form = ctk.CTkFrame(self, fg_color="transparent")
        form.pack(fill="both", expand=True, padx=18, pady=18)

        left = ctk.CTkFrame(form)
        right = ctk.CTkFrame(form)
        left.grid(row=0, column=0, sticky="nsew", padx=(0, 12))
        right.grid(row=0, column=1, sticky="nsew", padx=(12, 0))
        form.grid_columnconfigure(0, weight=1)
        form.grid_columnconfigure(1, weight=1)
        form.grid_rowconfigure(0, weight=1)

        row = 0
        ctk.CTkLabel(left, text="Add a new book", font=("Arial", 18, "bold")).grid(row=row, column=0, columnspan=2, pady=(0, 12), sticky="w")
        row += 1

        self.udc_e = self._labeled_entry(left, row, "UDC *")
        row += 1
        self.name_e = self._labeled_entry(left, row, "Title *")
        row += 1
        self.release_e = self._labeled_entry(left, row, "Release date (YYYY-MM-DD)")
        row += 1
        self.publisher_e = self._labeled_entry(left, row, "Publisher")
        row += 1

        self.location_menu: ctk.CTkOptionMenu | None = None
        self.location_choices: list[str] = []
        self.location_default: str | None = None
        self.location_row = row
        ctk.CTkLabel(left, text="Location *").grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        self.location_menu = ctk.CTkOptionMenu(left, values=["(loading…)"])
        self.location_menu.grid(row=row, column=1, sticky="ew", pady=6)
        row += 1

        self.year_e = self._labeled_entry(left, row, "Production year (YYYY)")
        row += 1
        self.language_e = self._labeled_entry(left, row, "Language")
        row += 1

        ctk.CTkLabel(left, text="Genre *").grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        self.genre_menu = ctk.CTkOptionMenu(left, values=["(loading…)"])
        self.genre_menu.grid(row=row, column=1, sticky="ew", pady=6)
        left.grid_columnconfigure(1, weight=1)
        row += 1

        self.copies_e = self._labeled_entry(left, row, "Number of copies *")
        row += 1

        # ---- Authors (RIGHT)
        ctk.CTkLabel(right, text="Authors * (select one or more)").pack(anchor="w", pady=(0, 8))
        self.authors_frame = ctk.CTkScrollableFrame(right, height=260)
        self.authors_frame.pack(fill="both", expand=True)

        # ---- Actions / status
        actions = ctk.CTkFrame(self, fg_color="transparent")
        actions.pack(fill="x", padx=18, pady=(6, 12))
        self.status_lbl = ctk.CTkLabel(actions, text="", text_color="#cccccc")
        self.status_lbl.pack(side="left")
        ctk.CTkButton(actions, text="Save book", command=self._on_save).pack(side="right")
        ctk.CTkButton(actions, text="Clear", command=self._clear).pack(side="right", padx=(0, 8))

        try:
            self._attach_cursor()
            self._load_genres()
            self._load_authors()
            self._load_location_enum()
            self._set_status("Ready.", "#8f8f8f")
        except Exception as e:
            self._set_status(f"Failed to load reference data: {e}", "#ff6666")

    def _labeled_entry(self, parent, row, label):
        ctk.CTkLabel(parent, text=label).grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        e = ctk.CTkEntry(parent)
        e.grid(row=row, column=1, sticky="ew", pady=6)
        return e

    def _set_status(self, msg: str, color: str):
        self.status_lbl.configure(text=msg, text_color=color)

    def _clear(self):
        for entry in (self.udc_e, self.name_e, self.release_e, self.publisher_e, self.year_e, self.language_e, self.copies_e):
            entry.delete(0, "end")

        if getattr(self, "location_menu", None):
            default_loc = getattr(self, "location_default", None)
            if not default_loc and getattr(self, "location_choices", None):
                default_loc = self.location_choices[0]
            if default_loc:
                self.location_menu.set(default_loc)

        if self.genre_name_to_id:
            first = next(iter(self.genre_name_to_id.keys()))
            self.genre_menu.set(first)

        for var in self.author_id_to_var.values():
            var.set(False)
        if self.location_choices:
            self.location_menu.set(self.location_default or self.location_choices[0])

        self._set_status("Cleared.", "#8f8f8f")

    def _attach_cursor(self):
        if not getattr(self.sql, "cursor", None):
            raise RuntimeError("Not connected. Click 'Connect' first.")
        self.cur = self.sql.cursor

    def _load_genres(self):
        self.cur.execute("SELECT genre_id, name FROM genre ORDER BY name")
        rows = self.cur.fetchall()
        if not rows:
            self.genre_menu.configure(values=["(no genres)"])
            self.genre_menu.set("(no genres)")
            self.genre_name_to_id.clear()
            return
        self.genre_name_to_id = {name: gid for (gid, name) in rows}
        self.genre_menu.configure(values=list(self.genre_name_to_id.keys()))
        self.genre_menu.set(next(iter(self.genre_name_to_id.keys())))

    def _load_authors(self):
        for child in self.authors_frame.winfo_children():
            child.destroy()
        self.author_id_to_var.clear()

        self.cur.execute("SELECT author_id, name FROM author ORDER BY name")
        rows = self.cur.fetchall()
        if not rows:
            ctk.CTkLabel(self.authors_frame, text="(No authors found)").pack(anchor="w", pady=4)
            return

        for aid, name in rows:
            var = ctk.BooleanVar(value=False)
            cb = ctk.CTkCheckBox(self.authors_frame, text=name, variable=var)
            cb.pack(anchor="w", pady=2)
            self.author_id_to_var[aid] = var

    def _load_location_enum(self):
        self.cur.execute("SHOW COLUMNS FROM book LIKE 'location'")
        row = self.cur.fetchone()
        if not row:
            self.location_choices = ["STORAGE", "HALL", "ISSUED"]
            self.location_default = "STORAGE"
        else:
            col_type = row[1]
            if col_type.startswith("enum(") and col_type.endswith(")"):
                raw = col_type[5:-1]
                self.location_choices = [s.strip().strip("'") for s in raw.split(",")]
            else:
                self.location_choices = ["STORAGE", "HALL", "ISSUED"]

            default_val = None
            try:
                default_val = row[4]
            except Exception:
                pass
            self.location_default = default_val if default_val else (self.location_choices[0] if self.location_choices else None)

        if not self.location_choices:
            self.location_choices = ["STORAGE", "HALL", "ISSUED"]
        self.location_menu.configure(values=self.location_choices)
        self.location_menu.set(self.location_default or self.location_choices[0])

    def _on_save(self):
        try:
            self._attach_cursor()
            data = self._collect_and_validate()
            if not data:
                return

            # self.sql.conn.start_transaction()

            insert_book_sql = (
                f"INSERT INTO book (udc, name, release_date, publisher, location, production_year, language, {self.GENRE_COL_IN_BOOK}) "
                f"VALUES (%s, %s, %s, %s, %s, %s, %s, %s)"
            )
            self.cur.execute(
                insert_book_sql,
                (
                    data["udc"],
                    data["name"],
                    data["release_date"],
                    data["publisher"],
                    data["location"],
                    data["production_year"],
                    data["language"],
                    data["genre_id"],
                ),
            )
            book_id = self.cur.lastrowid

            if data["author_ids"]:
                self.cur.executemany(
                    "INSERT INTO book_author (book_id, author_id) VALUES (%s, %s)",
                    [(book_id, aid) for aid in data["author_ids"]],
                )

            if data["copies"]:
                copies = int(data["copies"])  # ensure it's an int
                self.cur.executemany(
                    "INSERT INTO inventory_number (book_id) VALUES (%s)",
                    [(book_id,)] * copies
                )

            self.sql.conn.commit()
            self._set_status(f"✅ Book saved (ID {book_id}).", "#00a86b")
            self._clear()
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Save failed: {e}", "#ff4d4d")

    def _collect_and_validate(self) -> Optional[dict]:
        udc = self.udc_e.get().strip()
        name = self.name_e.get().strip()
        rel_str = self.release_e.get().strip()
        publisher = self.publisher_e.get().strip() or None
        location = self.location_menu.get().strip()
        year_str = self.year_e.get().strip()
        language = self.language_e.get().strip() or None
        genre_name = self.genre_menu.get().strip()
        copies = int(self.copies_e.get().strip())


        if not udc:
            self._set_status("UDC is required.", "#ffb300")
            return None
        if not name:
            self._set_status("Title is required.", "#ffb300")
            return None
        if genre_name not in self.genre_name_to_id:
            self._set_status("Please choose a valid genre.", "#ffb300")
            return None
        if not location or location not in self.location_choices:
            self._set_status("Please choose a valid location.", "#ffb300")
            return None
        if not copies or copies < 1:
            self._set_status("Please enter valid number of copies.", "#ffb300")
            return None

        release_date = None
        if rel_str:
            try:
                release_date = datetime.strptime(rel_str, "%Y-%m-%d").date()
            except ValueError:
                self._set_status("Release date must be YYYY-MM-DD.", "#ffb300")
                return None

        production_year = None
        if year_str:
            if not year_str.isdigit() or not (0 < int(year_str) <= 9999):
                self._set_status("Production year must be a 1–4 digit year.", "#ffb300")
                return None
            production_year = int(year_str)

        author_ids: List[int] = [aid for aid, var in self.author_id_to_var.items() if var.get()]
        if not author_ids:
            self._set_status("Select at least one author.", "#ffb300")
            return None

        return {
            "udc": udc,
            "name": name,
            "release_date": release_date,
            "publisher": publisher,
            "location": location,
            "production_year": production_year,
            "language": language,
            "copies": copies,
            "genre_id": self.genre_name_to_id[genre_name],
            "author_ids": author_ids,
        }
