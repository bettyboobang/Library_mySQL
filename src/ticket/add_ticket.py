#src/ticket/add_ticket
from datetime import datetime
from mysql.connector import errors
import customtkinter as ctk
from typing import Dict, List, Optional
from src.mySQL_setup.mysql_connect import MySQLHandler

class NewTicket(ctk.CTkFrame):
    def __init__(self, master, mysql_handler: MySQLHandler):
        super().__init__(master)
        self.sql: MySQLHandler = mysql_handler
        self.cur = None

        self.ticket_entries_widgets: List[Dict[str, ctk.CTkEntry | int]] = []#dictionary to store Entry widgets for each row in the list
        form = ctk.CTkFrame(self, fg_color="transparent")
        form.pack(fill="both", expand="True", padx=18, pady=18)

        left = ctk.CTkFrame(form)
        right = ctk.CTkFrame(form)
        left.grid(row=0, column=0, sticky="nsew", padx=(0, 12))
        right.grid(row=0, column=1, sticky="nsew", padx=(12, 0))
        form.grid_columnconfigure(0, weight=1)
        form.grid_columnconfigure(1, weight=10)
        form.grid_rowconfigure(0, weight=1)

        row = 0
        ctk.CTkLabel(left, text="Manage Tickets", font=("Classic Serif", 18, "bold")).grid(row=row, column=0,
                                                                                           columnspan=2, pady=(0, 12),
                                                                                           sticky="w")
        row += 1

        self.ticket_id_e = self._labeled_entry(left, row, "Ticket ID*")#fields for new ticket
        row += 1
        self.surname_e = self._labeled_entry(left, row, "Surname*")
        row += 1
        self.name_patronimic_e = self._labeled_entry(left, row, "Name/Patronimic *")
        row += 1
        self.home_address_e = self._labeled_entry(left, row, "Home Address *")
        row += 1
        self.phone_number_e = self._labeled_entry(left, row, "Phone Number *")
        row += 1
        self.birthday_e = self._labeled_entry(left, row, "Birthday (YYYY-MM-DD)")
        row += 1
        self.creation_date_e = self._labeled_entry(left, row, "Creation Date (YYYY-MM-DD)")
        row += 1

        left.grid_rowconfigure(1, weight=1)

        ctk.CTkLabel(right, text="Existing Tickets").pack(anchor="w", pady=(0, 8))#list of to=ickets
        self.tickets_frame = ctk.CTkScrollableFrame(right, height=300)
        self.tickets_frame.pack(fill="both", expand=True)

        actions = ctk.CTkFrame(self, fg_color="transparent")
        actions.pack(fill="x", padx=18, pady=(6, 12))
        self.status_lbl = ctk.CTkLabel(actions, text="", text_color="#cccccc")
        self.status_lbl.pack(side="left")
        ctk.CTkButton(actions, text="Add Ticket", command=self._on_add_ticket).pack(side="right")
        ctk.CTkButton(actions, text="Clear Form", command=self._clear_form).pack(side="right", padx=(0, 8))

        try:
            self._attach_cursor()
            self._load_current_tickets()
            self._set_status("Ready.", "#8f8f8f")
        except Exception as e:
            self._set_status(f"Failed to load ticket data: {e}", "#ff6666")

    def _labeled_entry(self, parent, row, label):#helper function for creating a Label + Entry pair
        ctk.CTkLabel(parent, text=label).grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        e = ctk.CTkEntry(parent)
        e.grid(row=row, column=1, sticky="ew", pady=6)
        return e

    def _set_status(self, msg: str, color: str):#set status bar message
        self.status_lbl.configure(text=msg, text_color=color)

    def _clear_form(self):#clear the add form fields
        for entry in (self.ticket_id_e, self.surname_e, self.name_patronimic_e,
                      self.home_address_e, self.phone_number_e, self.birthday_e,
                      self.creation_date_e):
            entry.delete(0, "end")
        self._set_status("Form cleared.", "#8f8f8f")

    def _attach_cursor(self):
        if not getattr(self.sql, "cursor", None):
            raise RuntimeError("Not connected. Click 'Connect' first.")
        self.cur = self.sql.cursor

    def _load_current_tickets(self):#load and display a list of existing tickets in the right panel
        for child in self.tickets_frame.winfo_children():
            child.destroy()
        self.ticket_entries_widgets.clear()

        self.cur.execute("""
                         SELECT ticket_id,
                                surname,
                                name_patronimic,
                                home_address,
                                phone_number,
                                birthday,
                                creation_date
                         FROM ticket
                         ORDER BY surname, name_patronimic
                         """)
        tickets = self.cur.fetchall()

        if not tickets:
            ctk.CTkLabel(self.tickets_frame, text="(No tickets found)").pack(anchor="w", pady=4)
            return

        header_frame = ctk.CTkFrame(self.tickets_frame, fg_color="gray20")#header creation
        header_frame.pack(fill="x", pady=(0, 5))
        headers = ["ID", "Surname", "Name/Patr.", "Address", "Phone", "Birthday", "Created", "Actions"]
        weights = [0, 2, 2, 3, 2, 1, 1, 2]

        for i, header in enumerate(headers):
            ctk.CTkLabel(header_frame, text=header, font=("Arial", 10, "bold")).grid(row=0, column=i, padx=5, pady=2,
                                                                                     sticky="w")
            header_frame.grid_columnconfigure(i, weight=weights[i])

        for row_data in tickets:#fill list with tickets
            (ticket_id, surname, name_patr, address, phone, bday, cr_date) = row_data

            entry_frame = ctk.CTkFrame(self.tickets_frame, fg_color="transparent")
            entry_frame.pack(fill="x", pady=2)

            row_widgets = {"ticket_id": ticket_id}#for saving fields

            ctk.CTkLabel(entry_frame, text=str(ticket_id)).grid(row=0, column=0, padx=5, sticky="w")

            surname_e = ctk.CTkEntry(entry_frame)
            surname_e.insert(0, surname if surname else "")
            surname_e.grid(row=0, column=1, padx=5, sticky="ew")
            row_widgets["surname_e"] = surname_e

            name_e = ctk.CTkEntry(entry_frame)
            name_e.insert(0, name_patr if name_patr else "")
            name_e.grid(row=0, column=2, padx=5, sticky="ew")
            row_widgets["name_patronimic_e"] = name_e

            address_e = ctk.CTkEntry(entry_frame)
            address_e.insert(0, address if address else "")
            address_e.grid(row=0, column=3, padx=5, sticky="ew")
            row_widgets["home_address_e"] = address_e

            phone_e = ctk.CTkEntry(entry_frame)
            phone_e.insert(0, phone if phone else "")
            phone_e.grid(row=0, column=4, padx=5, sticky="ew")
            row_widgets["phone_number_e"] = phone_e

            bday_e = ctk.CTkEntry(entry_frame, width=100)
            bday_e.insert(0, str(bday) if bday else "")
            bday_e.grid(row=0, column=5, padx=5, sticky="w")
            row_widgets["birthday_e"] = bday_e

            cr_date_e = ctk.CTkEntry(entry_frame, width=100)
            cr_date_e.insert(0, str(cr_date) if cr_date else "")
            cr_date_e.grid(row=0, column=6, padx=5, sticky="w")
            row_widgets["creation_date_e"] = cr_date_e

            # Кнопки дій
            btn_frame = ctk.CTkFrame(entry_frame, fg_color="transparent")
            btn_frame.grid(row=0, column=7, padx=5, sticky="w")

            update_btn = ctk.CTkButton(btn_frame, text="Update", width=60,
                                       command=lambda w=row_widgets: self._on_update_ticket(w))
            update_btn.pack(side="left", padx=(0, 4))

            delete_btn = ctk.CTkButton(btn_frame, text="Delete", width=60, fg_color="red", hover_color="darkred",
                                       command=lambda tid=ticket_id: self._on_delete_ticket(tid))
            delete_btn.pack(side="left")

            for i, weight in enumerate(weights):
                entry_frame.grid_columnconfigure(i, weight=weight)

            self.ticket_entries_widgets.append(row_widgets)

    def _collect_and_validate_ticket(self, is_update=False, widget_dict: Optional[Dict] = None) -> Optional[dict]:#collect and validate data from input fields (either from an add form or an update string).
        data = {}
        try:
            if is_update and widget_dict:
                data["ticket_id"] = widget_dict["ticket_id"] #data collection form update
                surname_str = widget_dict["surname_e"].get().strip()
                name_patr_str = widget_dict["name_patronimic_e"].get().strip()
                address_str = widget_dict["home_address_e"].get().strip()
                phone_str = widget_dict["phone_number_e"].get().strip()
                bday_str = widget_dict["birthday_e"].get().strip()
                cr_date_str = widget_dict["creation_date_e"].get().strip()
            else:
                # Збір даних з форми додавання
                ticket_id_str = self.ticket_id_e.get().strip()
                if not ticket_id_str:
                    self._set_status("Ticket ID is required.", "#ffb300")
                    return None
                data["ticket_id"] = int(ticket_id_str)  # Перевірка на int

                surname_str = self.surname_e.get().strip()
                name_patr_str = self.name_patronimic_e.get().strip()
                address_str = self.home_address_e.get().strip()
                phone_str = self.phone_number_e.get().strip()
                bday_str = self.birthday_e.get().strip()
                cr_date_str = self.creation_date_e.get().strip()

            # Перевірка обов'язкових полів
            if not surname_str:
                self._set_status("Surname is required.", "#ffb300")
                return None
            if not name_patr_str:
                self._set_status("Name/Patronimic is required.", "#ffb300")
                return None
            if not address_str:
                self._set_status("Home Address is required.", "#ffb300")
                return None
            if not phone_str:
                self._set_status("Phone Number is required.", "#ffb300")
                return None

            data["surname"] = surname_str
            data["name_patronimic"] = name_patr_str
            data["home_address"] = address_str
            data["phone_number"] = phone_str

            # Обробка дат (необов'язкові)
            data["birthday"] = datetime.strptime(bday_str, "%Y-%m-%d").date() if bday_str else None
            data["creation_date"] = datetime.strptime(cr_date_str, "%Y-%m-%d").date() if cr_date_str else None

            return data

        except ValueError as e:
            if "invalid literal for int()" in str(e):
                self._set_status("Ticket ID must be a number.", "#ffb300")
            else:
                self._set_status("Dates must be in YYYY-MM-DD format or empty.", "#ffb300")
            return None
        except Exception as e:
            self._set_status(f"Validation error: {e}", "#ff4d4d")
            return None

    def _on_add_ticket(self):
        """Обробник кнопки 'Add Ticket'."""
        try:
            self._attach_cursor()
            data = self._collect_and_validate_ticket(is_update=False)
            if not data:
                return

            insert_sql = """
                         INSERT INTO ticket (ticket_id, surname, name_patronimic, home_address,
                                             phone_number, birthday, creation_date)
                         VALUES (%s, %s, %s, %s, %s, %s, %s) \
                         """
            self.cur.execute(
                insert_sql,
                (
                    data["ticket_id"],
                    data["surname"],
                    data["name_patronimic"],
                    data["home_address"],
                    data["phone_number"],
                    data["birthday"],
                    data["creation_date"],
                ),
            )
            self.sql.conn.commit()
            self._set_status("✅ Ticket added successfully.", "#00a86b")
            self._clear_form()
            self._load_current_tickets()  # Оновити список
        except errors.IntegrityError as e:
            self.sql.conn.rollback()
            if e.errno == 1062:  # Duplicate entry
                self._set_status(f"❌ Add failed: Ticket ID {data['ticket_id']} already exists.", "#ff4d4d")
            else:
                self._set_status(f"❌ Add failed (DB Integrity): {e}", "#ff4d4d")
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Add ticket failed: {e}", "#ff4d4d")

    def _on_update_ticket(self, widget_dict: Dict):
        """Обробник кнопки 'Update' для конкретного рядка."""
        try:
            self._attach_cursor()
            data = self._collect_and_validate_ticket(is_update=True, widget_dict=widget_dict)
            if not data:
                return

            ticket_id = data["ticket_id"]

            update_sql = """
                         UPDATE ticket
                         SET surname         = %s,
                             name_patronimic = %s,
                             home_address    = %s,
                             phone_number    = %s,
                             birthday        = %s,
                             creation_date   = %s
                         WHERE ticket_id = %s \
                         """
            self.cur.execute(
                update_sql,
                (
                    data["surname"],
                    data["name_patronimic"],
                    data["home_address"],
                    data["phone_number"],
                    data["birthday"],
                    data["creation_date"],
                    ticket_id,
                ),
            )
            self.sql.conn.commit()
            self._set_status(f"✅ Ticket {ticket_id} updated successfully.", "#00a86b")
            # Необов'язково, але оновлює порядок сортування, якщо прізвище змінилося
            self._load_current_tickets()
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Update failed for ticket {widget_dict.get('ticket_id', 'N/A')}: {e}", "#ff4d4d")

    def _on_delete_ticket(self, ticket_id: int):
        """Обробник кнопки 'Delete' для конкретного рядка."""
        try:
            self._attach_cursor()
            delete_sql = "DELETE FROM ticket WHERE ticket_id = %s"
            self.cur.execute(delete_sql, (ticket_id,))
            self.sql.conn.commit()
            self._set_status(f"✅ Ticket {ticket_id} deleted.", "#00a86b")
            self._load_current_tickets()  # Оновити список
        except errors.IntegrityError as e:
            self.sql.conn.rollback()
            self._set_status(f"❌ Delete failed: Ticket {ticket_id} might be in use (e.g., in deliveries).", "#ff4d4d")
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Delete failed for ticket {ticket_id}: {e}", "#ff4d4d")


