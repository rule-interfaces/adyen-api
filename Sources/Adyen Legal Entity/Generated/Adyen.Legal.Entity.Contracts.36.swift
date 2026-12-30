public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct TermsOfServiceDocument: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
        package let termsofservicedocumentid: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public func termsOfServiceDocument(_ termsofservicedocumentid: String) -> Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceDocument {
        .init(contract: contract, id: id, termsofservicedocumentid: termsofservicedocumentid)
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceDocument {
    public func update(acceptedBy: String, ipAddress: String? = nil) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.AcceptTermsOfServiceResponse {
        try await self.contract.legalEntities.termsOfService.update(
            id: self.id,
            termsofservicedocumentid: self.termsofservicedocumentid,
            AdyenLegalEntityContracts.API.LegalEntities.TermsOfService.Request.Update(acceptedBy: acceptedBy, ipAddress: ipAddress)
        )
    }
}
