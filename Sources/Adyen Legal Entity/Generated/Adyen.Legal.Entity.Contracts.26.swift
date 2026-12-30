public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct BusinessLines: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var businessLines: Adyen.Legal.Entity.Path.LegalEntity.BusinessLines { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.BusinessLines {
    public func list() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLines { try await self.contract.legalEntities.businessLines.list(id: self.id) }
}
