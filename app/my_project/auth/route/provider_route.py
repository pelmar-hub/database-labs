from flask import Blueprint
from app.my_project.auth.controller.provider_controller import ProviderController

provider_bp = Blueprint('provider_bp', __name__)
controller = ProviderController()

provider_bp.route('/', methods=['GET'])(controller.get_all)
provider_bp.route('/', methods=['POST'])(controller.create)
provider_bp.route('/<int:provider_id>', methods=['PUT'])(controller.update)
provider_bp.route('/<int:provider_id>', methods=['DELETE'])(controller.delete)