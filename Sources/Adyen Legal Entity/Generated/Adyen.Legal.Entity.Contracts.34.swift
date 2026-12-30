public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct AcceptedTermsOfServiceDocumentStep: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
        package let termsofserviceacceptancereference: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public func acceptedTermsOfServiceDocument(_ termsofserviceacceptancereference: String) -> Adyen.Legal.Entity.Path.LegalEntity.AcceptedTermsOfServiceDocumentStep {
        .init(contract: contract, id: id, termsofserviceacceptancereference: termsofserviceacceptancereference)
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity.AcceptedTermsOfServiceDocumentStep {
    public func get(termsOfServiceDocumentFormat: String? = nil) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse {
        try await self.contract.legalEntities.acceptedTermsOfServiceDocument.get(
            id: self.id,
            termsofserviceacceptancereference: self.termsofserviceacceptancereference,
            AdyenLegalEntityContracts.API.LegalEntities.AcceptedTermsOfServiceDocument.Request.GetQuery(termsOfServiceDocumentFormat: termsOfServiceDocumentFormat)
        )
    }
}
