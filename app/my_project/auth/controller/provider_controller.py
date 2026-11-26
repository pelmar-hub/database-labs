from http import HTTPStatus
from flask import jsonify, request
from app.my_project.auth.service.provider_service import ProviderService

class ProviderController:
    def __init__(self):
        self.service = ProviderService()

    def get_all(self):
        return jsonify(self.service.get_all()), HTTPStatus.OK

    def create(self):
        data = request.get_json()
        try:
            res = self.service.create(data)
            return jsonify(res), HTTPStatus.CREATED
        except ValueError as err:
            return jsonify({'error': str(err)}), HTTPStatus.BAD_REQUEST

    def update(self, provider_id: int):
        data = request.get_json()
        res = self.service.update(provider_id, data)
        if not res:
            return jsonify({'message': 'Провайдера не знайдено'}), HTTPStatus.NOT_FOUND
        return jsonify(res), HTTPStatus.OK

    def delete(self, provider_id: int):
        if not self.service.delete(provider_id):
            return jsonify({'message': 'Провайдера не знайдено'}), HTTPStatus.NOT_FOUND
        return jsonify({'message': 'Провайдера видалено'}), HTTPStatus.OK