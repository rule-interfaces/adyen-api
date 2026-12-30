public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct PciQuestionnaires: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var pciQuestionnaires: Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public func list() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetPciQuestionnaireInfosResponse { try await self.contract.legalEntities.pciQuestionnaires.list(id: self.id) }
}
