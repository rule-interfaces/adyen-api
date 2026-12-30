public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct TermsOfServiceAcceptanceInfos: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var termsOfServiceAcceptanceInfos: Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceAcceptanceInfos { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.TermsOfServiceAcceptanceInfos {
    public func list() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetTermsOfServiceAcceptanceInfosResponse {
        try await self.contract.legalEntities.termsOfServiceAcceptanceInfos.list(id: self.id)
    }
}
