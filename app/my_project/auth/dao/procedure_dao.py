from sqlalchemy import text
from app.my_project.auth.domain.client import db

class ProcedureDAO:
    @staticmethod
    def call_insert_provider(company_name: str, iban_account: str):
        result = db.session.execute(
            text("CALL sp_insert_provider(:name, :iban)"),
            {"name": company_name, "iban": iban_account}
        ).mappings().all()
        db.session.commit()
        return [dict(row) for row in result]

    @staticmethod
    def call_add_template_by_names(client_name: str, company_name: str, template_name: str):
        result = db.session.execute(
            text("CALL sp_add_template_by_names(:c_name, :p_name, :t_name)"),
            {"c_name": client_name, "p_name": company_name, "t_name": template_name}
        ).mappings().all()
        db.session.commit()
        return [dict(row) for row in result]

    @staticmethod
    def call_insert_10_noname():
        result = db.session.execute(
            text("CALL sp_insert_10_noname_providers()")
        ).mappings().all()
        db.session.commit()
        return [dict(row) for row in result]

    @staticmethod
    def call_show_max_balance():
        result = db.session.execute(
            text("CALL sp_show_max_balance()")
        ).mappings().all()
        return [{"max_balance": float(row["max_balance"])} for row in result]

    @staticmethod
    def call_split_clients_cursor():
        result = db.session.execute(
            text("CALL sp_split_clients_random_cursor()")
        ).mappings().all()
        db.session.commit()
        return [dict(row) for row in result]