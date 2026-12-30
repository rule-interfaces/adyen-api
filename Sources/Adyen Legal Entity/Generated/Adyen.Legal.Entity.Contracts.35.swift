public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct PciQuestionnaire: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
        package let pciid: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public func pciQuestionnaire(_ pciid: String) -> Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaire { .init(contract: contract, id: id, pciid: pciid) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaire {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GetPciQuestionnaireResponse {
        try await self.contract.legalEntities.pciQuestionnaires.get(id: self.id, pciid: self.pciid)
    }
}
