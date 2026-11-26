from flask import Blueprint
from app.my_project.auth.controller.procedure_controller import ProcedureController

procedure_bp = Blueprint('procedure_bp', __name__)
controller = ProcedureController()

procedure_bp.route('/insert-provider', methods=['POST'])(controller.insert_provider)
procedure_bp.route('/add-template-mm', methods=['POST'])(controller.add_template_by_names)
procedure_bp.route('/insert-10-noname', methods=['POST'])(controller.insert_10_noname)
procedure_bp.route('/max-balance', methods=['GET'])(controller.get_max_balance)
procedure_bp.route('/cursor-split', methods=['POST'])(controller.split_clients_cursor)