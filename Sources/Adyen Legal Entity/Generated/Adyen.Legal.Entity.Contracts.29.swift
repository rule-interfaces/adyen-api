public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public struct SignPciTemplates: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public var signPciTemplates: Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.SignPciTemplates { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.SignPciTemplates {
    public func callAsFunction(pciTemplateReferences: [String], signedBy: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.PciSigningResponse {
        try await self.contract.legalEntities.pciQuestionnaires.signPciTemplates(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SignPciTemplates.RequestValues.CallAsFunction(pciTemplateReferences: pciTemplateReferences, signedBy: signedBy)
        )
    }
}
