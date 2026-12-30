public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct TermsOfServiceStatus: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var termsOfServiceStatus: Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceStatus { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceStatus {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.CalculateTermsOfServiceStatusResponse {
        try await self.contract.legalEntities.termsOfServiceStatus.get(id: self.id)
    }
}
