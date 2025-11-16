#src/delivery_desk/add_delivery_desk
from datetime import datetime
from mysql.connector import errors
import customtkinter as ctk
from typing import Dict, List, Optional
from src.mySQL_setup.mysql_connect import MySQLHandler


class DeliveryDeskScreen(ctk.CTkFrame):
    def __init__(self, master, mysql_handler: MySQLHandler):
        super().__init__(master)
        self.sql: MySQLHandler = mysql_handler
        self.cur = None

        self.ticket_id_to_name: Dict[int, str] = {}
        self.inv_number_to_book_info: Dict[int, str] = {}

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
        ctk.CTkLabel(left, text="Manage Deliveries", font=("Arial", 18, "bold")).grid(row=row, column=0, columnspan=2,
                                                                                      pady=(0, 12), sticky="w")
        row += 1

        ctk.CTkLabel(left, text="Ticket ID *").grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        self.ticket_id_menu = ctk.CTkOptionMenu(left, values=["(loading…)"])
        self.ticket_id_menu.grid(row=row, column=1, sticky="ew", pady=6)
        row += 1

        ctk.CTkLabel(left, text="Inventory Number *").grid(row=row, column=0, sticky="e", padx=(0, 8), pady=6)
        self.inv_number_menu = ctk.CTkOptionMenu(left, values=["(loading…)"])
        self.inv_number_menu.grid(row=row, column=1, sticky="ew", pady=6)
        row += 1

        self.given_date_e = self._labeled_entry(left, row, "Given Date (YYYY-MM-DD) *")
        row += 1
        self.final_date_e = self._labeled_entry(left, row, "Final Date (YYYY-MM-DD)")
        row += 1
        self.promised_date_e = self._labeled_entry(left, row, "Promised Date (YYYY-MM-DD) *")
        row += 1

        left.grid_columnconfigure(1, weight=1)

        # ---- Delivery entries (RIGHT)
        ctk.CTkLabel(right, text="Existing Deliveries").pack(anchor="w", pady=(0, 8))
        self.deliveries_frame = ctk.CTkScrollableFrame(right, height=260)
        self.deliveries_frame.pack(fill="both", expand=True)
        self.delivery_entries: List[Dict[str, ctk.CTkEntry]] = []  # Для зберігання полів і оновлення

        # ---- Actions / status
        actions = ctk.CTkFrame(self, fg_color="transparent")
        actions.pack(fill="x", padx=18, pady=(6, 12))
        self.status_lbl = ctk.CTkLabel(actions, text="", text_color="#cccccc")
        self.status_lbl.pack(side="left")
        ctk.CTkButton(actions, text="Add Delivery", command=self._on_add_delivery).pack(side="right")
        ctk.CTkButton(actions, text="Clear Form", command=self._clear_form).pack(side="right", padx=(0, 8))

        try:
            self._attach_cursor()
            self._load_tickets()
            self._load_inventory_numbers()
            self._load_current_deliveries()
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

    def _clear_form(self):
        if self.ticket_id_to_name:
            self.ticket_id_menu.set(next(iter(self.ticket_id_to_name.values())))
        if self.inv_number_to_book_info:
            self.inv_number_menu.set(next(iter(self.inv_number_to_book_info.values())))

        for entry in (self.given_date_e, self.final_date_e, self.promised_date_e):
            entry.delete(0, "end")
        self._set_status("Form cleared.", "#8f8f8f")

    def _attach_cursor(self):
        if not getattr(self.sql, "cursor", None):
            raise RuntimeError("Not connected. Click 'Connect' first.")
        self.cur = self.sql.cursor

    def _load_tickets(self):
        self.cur.execute(
            "SELECT ticket_id, CONCAT(surname, ' ', name_patronimic) AS full_name FROM ticket ORDER BY full_name")
        rows = self.cur.fetchall()
        if not rows:
            self.ticket_id_menu.configure(values=["(no tickets)"])
            self.ticket_id_menu.set("(no tickets)")
            self.ticket_id_to_name.clear()
            return
        self.ticket_id_to_name = {tid: name for (tid, name) in rows}
        self.ticket_id_menu.configure(values=list(self.ticket_id_to_name.values()))
        self.ticket_id_menu.set(next(iter(self.ticket_id_to_name.values())))

    def _load_inventory_numbers(self):
        self.cur.execute("""
                         SELECT inv.inv_number, CONCAT(b.name, ' (Inv: ', inv.inv_number, ')')
                         FROM inventory_number inv
                                  JOIN book b ON inv.book_id = b.book_id
                         ORDER BY b.name, inv.inv_number
                         """)
        rows = self.cur.fetchall()
        if not rows:
            self.inv_number_menu.configure(values=["(no inventory)"])
            self.inv_number_menu.set("(no inventory)")
            self.inv_number_to_book_info.clear()
            return
        self.inv_number_to_book_info = {inv_num: info for (inv_num, info) in rows}
        self.inv_number_menu.configure(values=list(self.inv_number_to_book_info.values()))
        self.inv_number_menu.set(next(iter(self.inv_number_to_book_info.values())))

    def _load_current_deliveries(self):
        for child in self.deliveries_frame.winfo_children():
            child.destroy()
        self.delivery_entries.clear()

        self.cur.execute("""SELECT dd.ticket_id, dd.inv_number, dd.given_date,dd.final_date, dd.promissed_date, CONCAT(t.surname, ' ', t.name_patronimic) AS reader_name,b.name AS book_title
                         FROM delivery_desk dd
                                  JOIN,ticket t ON dd.ticket_id = t.ticket_id
                                  JOIN inventory_number inv ON dd.inv_number = inv.inv_number
                                  JOIN book b ON inv.book_id = b.book_id
                         ORDER BY dd.given_date DESC""")
        deliveries = self.cur.fetchall()

        if not deliveries:
            ctk.CTkLabel(self.deliveries_frame, text="(No current deliveries)").pack(anchor="w", pady=4)
            return

        header_frame = ctk.CTkFrame(self.deliveries_frame, fg_color="gray20")
        header_frame.pack(fill="x", pady=(0, 5))
        ctk.CTkLabel(header_frame, text="Reader", font=("Arial", 10, "bold")).grid(row=0, column=0, padx=5, pady=2,
                                                                                   sticky="w")
        ctk.CTkLabel(header_frame, text="Book (Inv)", font=("Arial", 10, "bold")).grid(row=0, column=1, padx=5, pady=2,
                                                                                       sticky="w")
        ctk.CTkLabel(header_frame, text="Given Date", font=("Arial", 10, "bold")).grid(row=0, column=2, padx=5, pady=2,
                                                                                       sticky="w")
        ctk.CTkLabel(header_frame, text="Final Date", font=("Arial", 10, "bold")).grid(row=0, column=3, padx=5, pady=2,
                                                                                       sticky="w")
        ctk.CTkLabel(header_frame, text="Return Date", font=("Arial", 10, "bold")).grid(row=0, column=4, padx=5,
                                                                                          pady=2, sticky="w")
        ctk.CTkLabel(header_frame, text="Action", font=("Arial", 10, "bold")).grid(row=0, column=5, padx=5, pady=2,
                                                                                   sticky="w")
        header_frame.grid_columnconfigure(0, weight=1)
        header_frame.grid_columnconfigure(1, weight=1)

        for i, (ticket_id, inv_number, given_date, final_date, promised_date, reader_name, book_title) in enumerate(
                deliveries):
            entry_frame = ctk.CTkFrame(self.deliveries_frame, fg_color="transparent")
            entry_frame.pack(fill="x", pady=2)

            reader_label = ctk.CTkLabel(entry_frame, text=reader_name)
            reader_label.grid(row=0, column=0, padx=5, sticky="w")

            book_label = ctk.CTkLabel(entry_frame, text=f"{book_title} ({inv_number})")
            book_label.grid(row=0, column=1, padx=5, sticky="w")

            given_date_entry = ctk.CTkEntry(entry_frame, width=100)
            given_date_entry.insert(0, str(given_date) if given_date else "")
            given_date_entry.grid(row=0, column=2, padx=5, sticky="w")

            final_date_entry = ctk.CTkEntry(entry_frame, width=100)
            final_date_entry.insert(0, str(final_date) if final_date else "")
            final_date_entry.grid(row=0, column=3, padx=5, sticky="w")

            promised_date_entry = ctk.CTkEntry(entry_frame, width=100)
            promised_date_entry.insert(0, str(promised_date) if promised_date else "")
            promised_date_entry.grid(row=0, column=4, padx=5, sticky="w")

            update_btn = ctk.CTkButton(entry_frame, text="Update", width=60,
                                       command=lambda tid=ticket_id, inv=inv_number,
                                                      gd_e=given_date_entry, fd_e=final_date_entry,
                                                      pd_e=promised_date_entry:
                                       self._on_update_delivery(tid, inv, gd_e, fd_e, pd_e))
            update_btn.grid(row=0, column=5, padx=5, sticky="w")

            delete_btn = ctk.CTkButton(entry_frame, text="Delete", width=60, fg_color="red", hover_color="darkred",
                                       command=lambda tid=ticket_id, inv=inv_number: self._on_delete_delivery(tid, inv))
            delete_btn.grid(row=0, column=6, padx=5, sticky="w")

            entry_frame.grid_columnconfigure(0, weight=1)
            entry_frame.grid_columnconfigure(1, weight=1)
            self.delivery_entries.append({
                "ticket_id": ticket_id,
                "inv_number": inv_number,
                "given_date_entry": given_date_entry,
                "final_date_entry": final_date_entry,
                "promised_date_entry": promised_date_entry,
            })

    def _get_selected_ticket_id(self) -> Optional[int]:
        selected_name = self.ticket_id_menu.get()
        for tid, name in self.ticket_id_to_name.items():
            if name == selected_name:
                return tid
        return None

    def _get_selected_inv_number(self) -> Optional[int]:
        selected_info = self.inv_number_menu.get()
        for inv_num, info in self.inv_number_to_book_info.items():
            if info == selected_info:
                return inv_num
        return None

    def _on_add_delivery(self):
        try:
            self._attach_cursor()
            data = self._collect_and_validate_delivery()
            if not data:
                return

            insert_sql = (
                "INSERT INTO delivery_desk (ticket_id, inv_number, given_date, final_date, promissed_date) "
                "VALUES (%s, %s, %s, %s, %s)"
            )
            self.cur.execute(
                insert_sql,
                (
                    data["ticket_id"],
                    data["inv_number"],
                    data["given_date"],
                    data["final_date"],
                    data["promised_date"],
                ),
            )
            self.sql.conn.commit()
            self._set_status("✅ Delivery added successfully.", "#00a86b")
            self._clear_form()
            self._load_current_deliveries()  # Оновити список після додавання
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Add delivery failed: {e}", "#ff4d4d")

    def _on_update_delivery(self, ticket_id: int, inv_number: int,
                            given_date_entry: ctk.CTkEntry,
                            final_date_entry: ctk.CTkEntry,
                            promised_date_entry: ctk.CTkEntry):
        try:
            self._attach_cursor()
            given_date_str = given_date_entry.get().strip()
            final_date_str = final_date_entry.get().strip()
            promised_date_str = promised_date_entry.get().strip()

            given_date = datetime.strptime(given_date_str, "%Y-%m-%d").date() if given_date_str else None
            final_date = datetime.strptime(final_date_str, "%Y-%m-%d").date() if final_date_str else None
            promised_date = datetime.strptime(promised_date_str, "%Y-%m-%d").date() if promised_date_str else None

            if not given_date or not promised_date:
                self._set_status("Given Date and Promised Date are required for update.", "#ffb300")
                return

            update_sql = """
                         UPDATE delivery_desk
                         SET given_date     = %s, \
                             final_date     = %s, \
                             promissed_date = %s
                         WHERE ticket_id = %s \
                           AND inv_number = %s \
                         """
            self.cur.execute(update_sql, (given_date, final_date, promised_date, ticket_id, inv_number))
            self.sql.conn.commit()
            self._set_status(f"✅ Delivery for Ticket {ticket_id}, Inv {inv_number} updated.", "#00a86b")
            self._load_current_deliveries()  # Оновити список після оновлення
        except ValueError:
            self._set_status("Dates must be in YYYY-MM-DD format.", "#ffb300")
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Update failed: {e}", "#ff4d4d")

    def _on_delete_delivery(self, ticket_id: int, inv_number: int):
        try:
            self._attach_cursor()
            delete_sql = "DELETE FROM delivery_desk WHERE ticket_id = %s AND inv_number = %s"
            self.cur.execute(delete_sql, (ticket_id, inv_number))
            self.sql.conn.commit()
            self._set_status(f"✅ Delivery for Ticket {ticket_id}, Inv {inv_number} deleted.", "#00a86b")
            self._load_current_deliveries()  # Оновити список після видалення
        except (errors.Error, Exception) as e:
            try:
                self.sql.conn.rollback()
            except Exception:
                pass
            self._set_status(f"❌ Delete failed: {e}", "#ff4d4d")

    def _collect_and_validate_delivery(self) -> Optional[dict]:
        ticket_id = self._get_selected_ticket_id()
        inv_number = self._get_selected_inv_number()
        given_date_str = self.given_date_e.get().strip()
        final_date_str = self.final_date_e.get().strip()
        promised_date_str = self.promised_date_e.get().strip()

        if not ticket_id:
            self._set_status("Please select a Ticket ID.", "#ffb300")
            return None
        if not inv_number:
            self._set_status("Please select an Inventory Number.", "#ffb300")
            return None
        if not given_date_str:
            self._set_status("Given Date is required.", "#ffb300")
            return None
        if not promised_date_str:
            self._set_status("Promised Date is required.", "#ffb300")
            return None

        given_date = None
        try:
            given_date = datetime.strptime(given_date_str, "%Y-%m-%d").date()
        except ValueError:
            self._set_status("Given Date must be YYYY-MM-DD.", "#ffb300")
            return None

        final_date = None
        if final_date_str:
            try:
                final_date = datetime.strptime(final_date_str, "%Y-%m-%d").date()
            except ValueError:
                self._set_status("Final Date must be YYYY-MM-DD.", "#ffb300")
                return None

        promised_date = None
        try:
            promised_date = datetime.strptime(promised_date_str, "%Y-%m-%d").date()
        except ValueError:
            self._set_status("Promised Date must be YYYY-MM-DD.", "#ffb300")
            return None

        return {
            "ticket_id": ticket_id,
            "inv_number": inv_number,
            "given_date": given_date,
            "final_date": final_date,
            "promised_date": promised_date,
        }
