from app.my_project.auth.dao.procedure_dao import ProcedureDAO

class ProcedureService:
    def __init__(self):
        self.dao = ProcedureDAO()

    def insert_provider(self, data: dict):
        return self.dao.call_insert_provider(data["company_name"], data["iban_account"])

    def add_template_by_names(self, data: dict):
        return self.dao.call_add_template_by_names(
            data["client_name"], data["company_name"], data["template_name"]
        )

    def insert_10_noname(self):
        return self.dao.call_insert_10_noname()

    def get_max_balance(self):
        return self.dao.call_show_max_balance()

    def split_clients_cursor(self):
        return self.dao.call_split_clients_cursor()