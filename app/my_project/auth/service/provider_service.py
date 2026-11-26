from app.my_project.auth.dao.provider_dao import ProviderDAO
from app.my_project.auth.domain.service_provider import ServiceProvider

class ProviderService:
    def __init__(self):
        self.dao = ProviderDAO()

    def get_all(self):
        return [p.put_into_dto() for p in self.dao.find_all()]

    def create(self, data: dict):
        if not data.get('company_name') or not data.get('iban_account'):
            raise ValueError("Назва компанії та IBAN обов'язкові")
        provider = ServiceProvider(
            company_name=data.get('company_name'),
            iban_account=data.get('iban_account')
        )
        return self.dao.create(provider).put_into_dto()

    def update(self, provider_id: int, data: dict):
        updated = self.dao.update(provider_id, data)
        return updated.put_into_dto() if updated else None

    def delete(self, provider_id: int):
        return self.dao.delete(provider_id)