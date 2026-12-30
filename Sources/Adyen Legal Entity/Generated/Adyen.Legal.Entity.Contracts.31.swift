public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct TermsOfService: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var termsOfService: Adyen.Legal.Entity.Path.LegalEntity.TermsOfService { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.TermsOfService {
    public func create(
        language: String,
        type: AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create.TypeValue,
        termsOfServiceDocumentFormat: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetTermsOfServiceDocumentResponse {
        try await self.contract.legalEntities.termsOfService.create(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Create(language: language, type: type, termsOfServiceDocumentFormat: termsOfServiceDocumentFormat)
        )
    }
}
