from http import HTTPStatus
from flask import jsonify, request
from sqlalchemy.exc import SQLAlchemyError
from app.my_project.auth.service.procedure_service import ProcedureService

class ProcedureController:
    def __init__(self):
        self.service = ProcedureService()

    def insert_provider(self):
        try:
            res = self.service.insert_provider(request.get_json())
            return jsonify(res), HTTPStatus.CREATED
        except SQLAlchemyError as e:
            return jsonify({"error": str(e.orig)}), HTTPStatus.BAD_REQUEST

    def add_template_by_names(self):
        try:
            res = self.service.add_template_by_names(request.get_json())
            return jsonify(res), HTTPStatus.CREATED
        except SQLAlchemyError as e:
            return jsonify({"error": str(e.orig)}), HTTPStatus.BAD_REQUEST

    def insert_10_noname(self):
        try:
            res = self.service.insert_10_noname()
            return jsonify(res), HTTPStatus.CREATED
        except SQLAlchemyError as e:
            return jsonify({"error": str(e.orig)}), HTTPStatus.BAD_REQUEST

    def get_max_balance(self):
        res = self.service.get_max_balance()
        return jsonify(res), HTTPStatus.OK

    def split_clients_cursor(self):
        try:
            res = self.service.split_clients_cursor()
            return jsonify(res), HTTPStatus.OK
        except SQLAlchemyError as e:
            return jsonify({"error": str(e.orig)}), HTTPStatus.BAD_REQUEST