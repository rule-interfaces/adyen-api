public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public struct SigningRequired: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires {
    public var signingRequired: Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.SigningRequired { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity.PciQuestionnaires.SigningRequired {
    public func create(
        additionalSalesChannels: [AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create.AdditionalSalesChannels]? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.CalculatePciStatusResponse {
        try await self.contract.legalEntities.pciQuestionnaires.signingRequired.create(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.PciQuestionnaires.SigningRequired.Request.Create(additionalSalesChannels: additionalSalesChannels)
        )
    }
}
