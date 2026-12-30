public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public struct GeneratePciTemplates: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public var generatePciTemplates: Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.GeneratePciTemplates { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.GeneratePciTemplates {
    public func callAsFunction(
        additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction.AdditionalSalesChannels]? = nil,
        language: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.GeneratePciDescriptionResponse {
        try await self.contract.legalEntities.pciQuestionnaires.generatePciTemplates(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.GeneratePciTemplates.RequestValues.CallAsFunction(additionalSalesChannels: additionalSalesChannels, language: language)
        )
    }
}
