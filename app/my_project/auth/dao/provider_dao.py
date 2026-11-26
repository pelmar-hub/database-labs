from app.my_project.auth.domain.client import db
from app.my_project.auth.domain.service_provider import ServiceProvider

class ProviderDAO:
    @staticmethod
    def find_all():
        return ServiceProvider.query.all()

    @staticmethod
    def find_by_id(provider_id: int):
        return ServiceProvider.query.get(provider_id)

    @staticmethod
    def create(provider: ServiceProvider):
        db.session.add(provider)
        db.session.commit()
        return provider

    @staticmethod
    def update(provider_id: int, data: dict):
        provider = ServiceProvider.query.get(provider_id)
        if provider:
            provider.company_name = data.get('company_name', provider.company_name)
            provider.iban_account = data.get('iban_account', provider.iban_account)
            db.session.commit()
        return provider

    @staticmethod
    def delete(provider_id: int):
        provider = ServiceProvider.query.get(provider_id)
        if provider:
            db.session.delete(provider)
            db.session.commit()
            return True
        return False
    